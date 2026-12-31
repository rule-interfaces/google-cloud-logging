import Google_CloudLogging
import Google_CloudLogging_Test_Support
import Testing

@Suite struct `Google.CloudLogging.API.Laws Tests` {}

extension `Google.CloudLogging.API.Laws Tests` {
    static let calls: [(call: Google.CloudLogging.API.Call, method: HTTP.Method, target: String)] = [
        (.entries(.list(.init(.init(), .init(resourceNames: ["projects/p"])))), .post, "/v2/entries:list"),
        (.projects(.sinks(.get(.init(projectId: "p", sinkId: "s", .init())))), .get, "/v2/projects/p/sinks/s"),
        (.folders(.locations(.buckets(.get(.init(folderId: "f", locationId: "l", bucketId: "b", .init()))))), .get, "/v2/folders/f/locations/l/buckets/b"),
        (.settings(.update(.init(parentType: "billingAccounts", parentId: "b", .init(), .init()))), .patch, "/v2/billingAccounts/b/settings"),
        (.projects(.metrics(.list(.init(projectId: "p", .init(pageSize: 2))))), .get, "/v2/projects/p/metrics?pageSize=2"),
    ]

    @Test(arguments: calls)
    func `a call type is named, sent to its address and read back through the public import`(
        call: Google.CloudLogging.API.Call,
        method: HTTP.Method,
        target: String
    ) throws {
        let request = try Google.CloudLogging.API.router.request(for: call)
        #expect(request.method == method)
        #expect(request.target.reference == target)
        #expect(try Google.CloudLogging.API.Laws.reads(call))
    }

    @Test
    func `a call for a parent of any kind is read back as the call of the kind it names`() throws {
        let call = Google.CloudLogging.API.Call.sinks(.get(.init(parentType: "organizations", parentId: "o", sinkId: "s", .init())))
        let request = try Google.CloudLogging.API.router.request(for: call)
        #expect(request.target.reference == "/v2/organizations/o/sinks/s")
        #expect(try !Google.CloudLogging.API.Laws.reads(call))
        let typed = Google.CloudLogging.API.Call.organizations(.sinks(.get(.init(organizationId: "o", sinkId: "s", .init()))))
        #expect(try Google.CloudLogging.API.router.request(for: typed).target.reference == request.target.reference)
    }
}
