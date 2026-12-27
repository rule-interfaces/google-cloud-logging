import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSinksResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var sinks: [Google.CloudLogging.LogSink]?

        public init(nextPageToken: String? = nil, sinks: [Google.CloudLogging.LogSink]? = nil) {
            self.nextPageToken = nextPageToken
            self.sinks = sinks
        }
    }
}
