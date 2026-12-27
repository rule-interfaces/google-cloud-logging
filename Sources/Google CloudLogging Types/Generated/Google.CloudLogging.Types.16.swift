import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListRecentQueriesResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("recentQueries")
        public var recentQueries: [Google.CloudLogging.RecentQuery]?
        public var unreachable: [String]?

        public init(nextPageToken: String? = nil, recentQueries: [Google.CloudLogging.RecentQuery]? = nil, unreachable: [String]? = nil) {
            self.nextPageToken = nextPageToken
            self.recentQueries = recentQueries
            self.unreachable = unreachable
        }
    }
}
