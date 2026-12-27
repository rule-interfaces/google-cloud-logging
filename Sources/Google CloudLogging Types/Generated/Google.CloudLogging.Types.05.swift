import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListLinksResponse: Hashable, Sendable, JSON.Coded {
        public var links: [Google.CloudLogging.Link]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(links: [Google.CloudLogging.Link]? = nil, nextPageToken: String? = nil) {
            self.links = links
            self.nextPageToken = nextPageToken
        }
    }
}
