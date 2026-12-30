import Google_CloudLogging
import Testing

@Suite struct `Google.CloudLogging.Values Tests` {

    @Test(arguments: ["3.5s", "-3.5s", "1.000000001s"])
    func `a duration is made, written and read with the package's one import`(text: String) throws {
        let latency = Coder.Text<Google.ProtocolBuffers.Duration>(text: text)
        #expect(latency.value != nil)
        let request = Google.CloudLogging.HttpRequest(latency: latency)
        let again = try Google.CloudLogging.HttpRequest.coder.parse(json: try Google.CloudLogging.HttpRequest.coder.json(request))
        #expect(again.latency?.text == text)
        #expect(again.latency?.value == latency.value)
    }

    @Test
    func `a mask of two paths is made and sent`() throws {
        let mask = try #require(Google.ProtocolBuffers.FieldMask(jsonPaths: ["destination", "includeChildren"]))
        let text = try Coder.Text(mask).text
        #expect(text == "destination,includeChildren")
        #expect(Coder.Text<Google.ProtocolBuffers.FieldMask>(text: text).value == mask)
    }
}
