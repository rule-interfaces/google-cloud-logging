import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListLogsResponse: Hashable, Sendable, JSON.Coded {
        @Named("logNames")
        public var logNames: [String]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(logNames: [String]? = nil, nextPageToken: String? = nil) {
            self.logNames = logNames
            self.nextPageToken = nextPageToken
        }
    }
}
