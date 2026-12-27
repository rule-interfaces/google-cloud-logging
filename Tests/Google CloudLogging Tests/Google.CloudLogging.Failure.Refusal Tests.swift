import Byte
import Google_CloudLogging
import HTTP
import HTTP_Router
import HTTP_Router_Interface
import Testing

@Suite struct `Google.CloudLogging.Failure.Refusal Tests` {}

extension `Google.CloudLogging.Failure.Refusal Tests` {
    static func answering(_ status: HTTP.Status, _ body: String) -> Google.CloudLogging.Path {
        Google.CloudLogging.Path(
            Google.CloudLogging.API(sending: { _ in
                HTTP.Router.Response(status: status, headers: [], content: body.utf8.map(Byte.init(bitPattern:)))
            })
        )
    }

    @Test
    func `a refusal keeps Google's code, status, words and details`() async {
        let logging = Self.answering(
            .notFound,
            """
            {"error": {"code": 404, "message": "Sink s does not exist", "status": "NOT_FOUND",
                       "details": [{"@type": "type.googleapis.com/google.rpc.ErrorInfo"}]}}
            """
        )
        await #expect {
            try await logging.project("p").sink("s").delete()
        } throws: { error in
            guard case Google.CloudLogging.Failure.refused(.notFound, let explanation?) = error else { return false }
            return explanation.code == 404 && explanation.status == "NOT_FOUND"
                && explanation.message == "Sink s does not exist" && explanation.details?.count == 1
        }
    }

    @Test
    func `a refusal that is no JSON keeps its status`() async {
        await #expect(throws: Google.CloudLogging.Failure.refused(.badGateway, nil)) {
            try await Self.answering(.badGateway, "<html>").project("p").sink("s").delete()
        }
    }

    @Test
    func `a refusal is written as Google writes it and read back`() throws {
        let refusal = Google.CloudLogging.Failure.Refusal()
        let failure = Google.CloudLogging.Failure.refused(.conflict, .init(code: 409, message: "Exists.", status: "ALREADY_EXISTS"))
        var response = HTTP.Router.Response(status: .ok, headers: [], content: nil)
        try refusal.serialize(failure, into: &response)
        #expect(response.status == .conflict)
        #expect(try refusal.parse(&response) == failure)
    }
}
