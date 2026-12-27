import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListLogScopesResponse: Hashable, Sendable, JSON.Coded {
        @Named("logScopes")
        public var logScopes: [Google.CloudLogging.LogScope]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(logScopes: [Google.CloudLogging.LogScope]? = nil, nextPageToken: String? = nil) {
            self.logScopes = logScopes
            self.nextPageToken = nextPageToken
        }
    }
}
