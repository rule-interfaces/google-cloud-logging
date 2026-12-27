import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListSavedQueriesResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("savedQueries")
        public var savedQueries: [Google.CloudLogging.SavedQuery]?
        public var unreachable: [String]?

        public init(nextPageToken: String? = nil, savedQueries: [Google.CloudLogging.SavedQuery]? = nil, unreachable: [String]? = nil) {
            self.nextPageToken = nextPageToken
            self.savedQueries = savedQueries
            self.unreachable = unreachable
        }
    }
}
