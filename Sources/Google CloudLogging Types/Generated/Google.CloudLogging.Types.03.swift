import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListExclusionsResponse: Hashable, Sendable, JSON.Coded {
        public var exclusions: [Google.CloudLogging.LogExclusion]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(exclusions: [Google.CloudLogging.LogExclusion]? = nil, nextPageToken: String? = nil) {
            self.exclusions = exclusions
            self.nextPageToken = nextPageToken
        }
    }
}
