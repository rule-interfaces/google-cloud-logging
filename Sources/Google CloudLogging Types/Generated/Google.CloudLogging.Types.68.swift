import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilterExpression: Hashable, Sendable, JSON.Coded {
        public var comparator: Google.CloudLogging.FilterExpression.Comparator?
        @Named("fieldSource")
        public var fieldSource: Google.CloudLogging.FieldSource?
        @Named("fieldSourceValue")
        public var fieldSourceValue: Google.CloudLogging.FieldSource?
        @Named("isNegation")
        public var isNegation: Bool?
        @Named("literalValue")
        public var literalValue: JSON?

        public init(
            comparator: Google.CloudLogging.FilterExpression.Comparator? = nil,
            fieldSource: Google.CloudLogging.FieldSource? = nil,
            fieldSourceValue: Google.CloudLogging.FieldSource? = nil,
            isNegation: Bool? = nil,
            literalValue: JSON? = nil
        ) {
            self.comparator = comparator
            self.fieldSource = fieldSource
            self.fieldSourceValue = fieldSourceValue
            self.isNegation = isNegation
            self.literalValue = literalValue
        }
    }
}

extension Google.CloudLogging.FilterExpression.Comparator {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "COMPARATOR_UNSPECIFIED": .comparatorUnspecified
            case "EQUALS": .equals
            case "MATCHES_REGEXP": .matchesRegexp
            case "GREATER_THAN": .greaterThan
            case "LESS_THAN": .lessThan
            case "GREATER_THAN_EQUALS": .greaterThanEquals
            case "LESS_THAN_EQUALS": .lessThanEquals
            case "IS_NULL": .isNull
            case "IN": .`in`
            case "LIKE": .like
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .comparatorUnspecified: "COMPARATOR_UNSPECIFIED"
        case .equals: "EQUALS"
        case .matchesRegexp: "MATCHES_REGEXP"
        case .greaterThan: "GREATER_THAN"
        case .lessThan: "LESS_THAN"
        case .greaterThanEquals: "GREATER_THAN_EQUALS"
        case .lessThanEquals: "LESS_THAN_EQUALS"
        case .isNull: "IS_NULL"
        case .`in`: "IN"
        case .like: "LIKE"
        case .other(let value): value
        }
    }
}

extension Google.CloudLogging.FilterExpression {
    public enum Comparator: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case comparatorUnspecified
        case equals
        case matchesRegexp
        case greaterThan
        case lessThan
        case greaterThanEquals
        case lessThanEquals
        case isNull
        case `in`
        case like
        case other(String)
    }
}
