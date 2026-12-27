import Byte
import Google_CloudLogging
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import JSON
import Synchronization
import Testing

@Suite struct `Google.CloudLogging Tests` {}

extension `Google.CloudLogging Tests` {
    static func read<Value: JSON.Coded>(_ text: String, as type: Value.Type) throws -> Value {
        let bytes = text.utf8.map(Byte.init(bitPattern:))
        return try Value.coder.parse(bytes.span)
    }

    static func answering(_ body: String) -> Google.CloudLogging.Path {
        Google.CloudLogging.Path(
            Google.CloudLogging.API(sending: { _ in
                HTTP.Router.Response(status: .ok, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test
    func `the policy that the description gives as its example is read, written and read again`() throws {
        let policy = try Self.read(
            """
            {"bindings": [
              {"role": "roles/resourcemanager.organizationAdmin", "members": ["user:mike@example.com", "group:admins@example.com",
               "domain:google.com", "serviceAccount:my-project-id@appspot.gserviceaccount.com"]},
              {"role": "roles/resourcemanager.organizationViewer", "members": ["user:eve@example.com"],
               "condition": {"title": "expirable access", "description": "Does not grant access after Sep 2020",
                             "expression": "request.time < timestamp('2020-10-01T00:00:00.000Z')"}}],
             "etag": "BwWWja0YfJA=", "version": 3}
            """,
            as: Google.CloudLogging.Policy.self
        )
        #expect(policy.version == 3)
        #expect(policy.etag?.bytes.map(\.bitPattern) == [0x07, 0x05, 0x96, 0x8D, 0xAD, 0x18, 0x7C, 0x90])
        #expect(policy.bindings?.last?.condition?.title == "expirable access")
        let again = try Google.CloudLogging.Policy.coder.parse(json: try Google.CloudLogging.Policy.coder.json(policy))
        #expect(again == policy)
    }

    @Test
    func `a listed entry keeps its time, severity, payload and request`() async throws {
        let logging = Self.answering(
            """
            {"entries": [{"logName": "projects/p/logs/app", "timestamp": "2026-12-25T10:30:00.123456789Z", "severity": "WARNING",
                          "jsonPayload": {"message": "slow", "tries": 2}, "labels": {"zone": "a"},
                          "httpRequest": {"requestMethod": "GET", "status": 200, "latency": "3.5s", "responseSize": "9007199254740993"}}],
             "nextPageToken": "next"}
            """
        )
        let reply = try await logging.entries.list(resourceNames: ["projects/p"], filter: "severity>=WARNING")
        let entry = try #require(reply.entries?.first)
        #expect(reply.nextPageToken == "next")
        #expect(entry.severity == .warning)
        #expect(entry.timestamp?.text == "2026-12-25T10:30:00.123456789Z")
        #expect(entry.timestamp?.value != nil)
        #expect(entry.jsonPayload?.count == 2)
        #expect(entry.labels == ["zone": "a"])
        #expect(entry.httpRequest?.status == 200)
        #expect(entry.httpRequest?.latency?.value == Google.ProtocolBuffers.Duration(seconds: 3, nanoseconds: 500_000_000))
        #expect(entry.httpRequest?.responseSize?.value == 9_007_199_254_740_993)
    }

    @Test
    func `the same call stands under a project, a folder, an organization, a billing account and a parent of any kind`() async throws {
        // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
        let asked = Mutex<[Swift.String?]>([])
        let logging = Google.CloudLogging.Path(
            Google.CloudLogging.API(sending: { request in
                asked.withLock { $0.append(request.target.reference) }
                return HTTP.Router.Response(status: .ok, headers: [], content: "{}".utf8.map(Byte.init(bitPattern:)))
            })
        )

        _ = try await logging.project("p").sinks.list()
        _ = try await logging.folder("f").sinks.list()
        _ = try await logging.organization("o").sinks.list()
        _ = try await logging.billingAccount("b").sinks.list()
        _ = try await logging.parent("projects", "p").sinks.list()

        #expect(
            asked.withLock { $0 } == [
                "/v2/projects/p/sinks",
                "/v2/folders/f/sinks",
                "/v2/organizations/o/sinks",
                "/v2/billingAccounts/b/sinks",
                "/v2/projects/p/sinks",
            ]
        )
    }

    @Test
    func `a delete that Google answers with an empty object gives nothing back`() async throws {
        await #expect(throws: Never.self) {
            try await Self.answering("{}").project("p").sink("s").delete()
        }
    }
}
