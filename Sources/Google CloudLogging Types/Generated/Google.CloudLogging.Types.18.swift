import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LoggingQuery: Hashable, Sendable, JSON.Coded {
        public var filter: String?
        @Named("summaryFieldEnd")
        public var summaryFieldEnd: Int32?
        @Named("summaryFieldStart")
        public var summaryFieldStart: Int32?
        @Named("summaryFields")
        public var summaryFields: [Google.CloudLogging.SummaryField]?

        public init(filter: String? = nil, summaryFieldEnd: Int32? = nil, summaryFieldStart: Int32? = nil, summaryFields: [Google.CloudLogging.SummaryField]? = nil) {
            self.filter = filter
            self.summaryFieldEnd = summaryFieldEnd
            self.summaryFieldStart = summaryFieldStart
            self.summaryFields = summaryFields
        }
    }
}
