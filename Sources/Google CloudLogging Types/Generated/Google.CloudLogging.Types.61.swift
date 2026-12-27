import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterPredicate: Hashable, Sendable, JSON.Coded {
        @Named("childPredicates")
        public var childPredicates: [Google.CloudLogging.FilterPredicate]?
        @Named("leafPredicate")
        public var leafPredicate: Google.CloudLogging.FilterExpression?
        @Named("operatorType")
        public var operatorType: Google.CloudLogging.FilterPredicate.OperatorType?

        public init(
            childPredicates: [Google.CloudLogging.FilterPredicate]? = nil,
            leafPredicate: Google.CloudLogging.FilterExpression? = nil,
            operatorType: Google.CloudLogging.FilterPredicate.OperatorType? = nil
        ) {
            self.childPredicates = childPredicates
            self.leafPredicate = leafPredicate
            self.operatorType = operatorType
        }
    }
}

extension Google.CloudLogging.FilterPredicate.OperatorType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "OPERATOR_TYPE_UNSPECIFIED": .operatorTypeUnspecified
            case "AND": .and
            case "OR": .or
            case "LEAF": .leaf
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .operatorTypeUnspecified: "OPERATOR_TYPE_UNSPECIFIED"
        case .and: "AND"
        case .or: "OR"
        case .leaf: "LEAF"
        case .other(let value): value
        }
    }
}

extension Google.CloudLogging.FilterPredicate {
    public enum OperatorType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case operatorTypeUnspecified
        case and
        case or
        case leaf
        case other(String)
    }
}
