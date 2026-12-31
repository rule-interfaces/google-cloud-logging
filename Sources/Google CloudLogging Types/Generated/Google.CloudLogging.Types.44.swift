public import Coder
import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct QueryBuilderConfig: Hashable, Sendable, JSON.Coded {
        @Named("fieldSources")
        public var fieldSources: [Google.CloudLogging.FieldSource]?
        public var filter: Google.CloudLogging.FilterPredicate?
        public var limit: Coder::Coder.Text<Int64>?
        @Named("orderBys")
        public var orderBys: [Google.CloudLogging.SortOrderParameter]?
        @Named("resourceNames")
        public var resourceNames: [String]?
        @Named("searchTerm")
        public var searchTerm: String?

        @inline(never)
        public init(
            fieldSources: [Google.CloudLogging.FieldSource]? = nil,
            filter: Google.CloudLogging.FilterPredicate? = nil,
            limit: Coder::Coder.Text<Int64>? = nil,
            orderBys: [Google.CloudLogging.SortOrderParameter]? = nil,
            resourceNames: [String]? = nil,
            searchTerm: String? = nil
        ) {
            self.fieldSources = fieldSources
            self.filter = filter
            self.limit = limit
            self.orderBys = orderBys
            self.resourceNames = resourceNames
            self.searchTerm = searchTerm
        }
    }
}
