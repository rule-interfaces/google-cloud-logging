#if HTTPClient
    import Byte
    import Google_CloudLogging
    import Google_CloudLogging_HTTP_Client
    import HTTP
    import HTTP_Client
    import HTTP_Client_Interface
    import HTTP_Router
    import IETF_RFC_3986
    import IETF_RFC_6750
    import IETF_RFC_9110
    import Synchronization
    import Testing

    @Suite struct `Google.CloudLogging Client Tests` {}

    extension `Google.CloudLogging Client Tests` {
        @Test(
            arguments: [
                (origin: nil, address: "https://logging.googleapis.com"),
                (origin: "https://logging.europe-west4.rep.googleapis.com", address: "https://logging.europe-west4.rep.googleapis.com"),
            ] as [(origin: String?, address: String)]
        )
        func `writing an entry is one request with its method, address, token and body`(origin: String?, address: String) async throws {
            // SAFETY: a Mutex, not an actor: it guards only short appends and reads of this record, none across an await; no atomic holds a collection.
            let asked = Mutex<[HTTP.Router.Request]>([])
            let network = HTTP.Client.answered { request in
                asked.withLock { $0.append(request) }
                return HTTP.Router.Response(status: .ok, headers: [], content: "{}".utf8.map(Byte.init(bitPattern:)))
            }
            let access = try IETF.RFC.`6750`.Bearer(token: "invented")
            let client =
                if let origin {
                    try Google.CloudLogging.client(access: access, origin: IETF.RFC.`3986`.URI(origin), over: network)
                } else {
                    try Google.CloudLogging.client(access: access, over: network)
                }

            _ = try await Google.CloudLogging.Path(Google.CloudLogging.API(over: client)).entries
                .write(entries: [.init(severity: .error, textPayload: "Hello")], logName: "projects/p/logs/app")

            #expect(asked.withLock { $0.count } == 1)
            let request = try #require(asked.withLock { $0.first })
            #expect(request.method == .post)
            #expect(request.target.reference == address + "/v2/entries:write")
            #expect(request.headers[.authorization].map(\.text) == ["Bearer invented"])
            #expect(request.headers[.contentType].map(\.text) == ["application/json"])
            #expect(
                String(decoding: (request.content ?? []).map(\.bitPattern), as: UTF8.self)
                    == #"{"entries":[{"severity":"ERROR","textPayload":"Hello"}],"logName":"projects/p/logs/app"}"#
            )
        }
    }
#endif
