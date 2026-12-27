public import Google_CloudLogging

extension Google.CloudLogging.API {
    public enum Laws {}
}

extension Google.CloudLogging.API.Laws {
    public static func reads(_ call: Google.CloudLogging.API.Call) throws(HTTP.Router.Error) -> Bool {
        try HTTP.Law.reads(call, with: Google.CloudLogging.API.router)
    }
}
