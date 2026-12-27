import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListLogMetricsResponse: Hashable, Sendable, JSON.Coded {
        public var metrics: [Google.CloudLogging.LogMetric]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(metrics: [Google.CloudLogging.LogMetric]? = nil, nextPageToken: String? = nil) {
            self.metrics = metrics
            self.nextPageToken = nextPageToken
        }
    }
}
