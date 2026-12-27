import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectedField: Hashable, Sendable, JSON.Coded {
        public var alias: String?
        public var cast: String?
        public var field: String?
        public var operation: Google.CloudLogging.ProjectedField.Operation?
        @Named("regexExtraction")
        public var regexExtraction: String?
        @Named("sqlAggregationFunction")
        public var sqlAggregationFunction: Google.CloudLogging.FunctionApplication?
        @Named("truncationGranularity")
        public var truncationGranularity: String?
        @Named("virtualField")
        public var virtualField: Google.CloudLogging.VirtualField?

        public init(
            alias: String? = nil,
            cast: String? = nil,
            field: String? = nil,
            operation: Google.CloudLogging.ProjectedField.Operation? = nil,
            regexExtraction: String? = nil,
            sqlAggregationFunction: Google.CloudLogging.FunctionApplication? = nil,
            truncationGranularity: String? = nil,
            virtualField: Google.CloudLogging.VirtualField? = nil
        ) {
            self.alias = alias
            self.cast = cast
            self.field = field
            self.operation = operation
            self.regexExtraction = regexExtraction
            self.sqlAggregationFunction = sqlAggregationFunction
            self.truncationGranularity = truncationGranularity
            self.virtualField = virtualField
        }
    }
}

extension Google.CloudLogging.ProjectedField.Operation {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FIELD_OPERATION_UNSPECIFIED": .fieldOperationUnspecified
            case "NO_SETTING": .noSetting
            case "GROUP_BY": .groupBy
            case "AGGREGATE": .aggregate
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .fieldOperationUnspecified: "FIELD_OPERATION_UNSPECIFIED"
        case .noSetting: "NO_SETTING"
        case .groupBy: "GROUP_BY"
        case .aggregate: "AGGREGATE"
        case .other(let value): value
        }
    }
}

extension Google.CloudLogging.ProjectedField {
    public enum Operation: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case fieldOperationUnspecified
        case noSetting
        case groupBy
        case aggregate
        case other(String)
    }
}
