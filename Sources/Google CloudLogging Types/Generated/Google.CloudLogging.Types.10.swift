import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListViewsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var views: [Google.CloudLogging.LogView]?

        public init(nextPageToken: String? = nil, views: [Google.CloudLogging.LogView]? = nil) {
            self.nextPageToken = nextPageToken
            self.views = views
        }
    }
}
