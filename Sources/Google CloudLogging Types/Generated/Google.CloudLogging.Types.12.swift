import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListBucketsResponse: Hashable, Sendable, JSON.Coded {
        public var buckets: [Google.CloudLogging.LogBucket]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(buckets: [Google.CloudLogging.LogBucket]? = nil, nextPageToken: String? = nil) {
            self.buckets = buckets
            self.nextPageToken = nextPageToken
        }
    }
}
