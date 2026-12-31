import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OpsAnalyticsQuery: Hashable, Sendable, JSON.Coded {
        @Named("queryBuilder")
        public var queryBuilder: Google.CloudLogging.QueryBuilderConfig?
        @Named("sqlQueryText")
        public var sqlQueryText: String?

        @inline(never)
        public init(queryBuilder: Google.CloudLogging.QueryBuilderConfig? = nil, sqlQueryText: String? = nil) {
            self.queryBuilder = queryBuilder
            self.sqlQueryText = sqlQueryText
        }
    }
}
