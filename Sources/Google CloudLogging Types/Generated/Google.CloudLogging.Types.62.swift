import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SortOrderParameter: Hashable, Sendable, JSON.Coded {
        @Named("fieldSource")
        public var fieldSource: Google.CloudLogging.FieldSource?
        @Named("sortOrderDirection")
        public var sortOrderDirection: Google.CloudLogging.SortOrderParameter.SortOrderDirection?

        public init(fieldSource: Google.CloudLogging.FieldSource? = nil, sortOrderDirection: Google.CloudLogging.SortOrderParameter.SortOrderDirection? = nil) {
            self.fieldSource = fieldSource
            self.sortOrderDirection = sortOrderDirection
        }
    }
}

extension Google.CloudLogging.SortOrderParameter.SortOrderDirection {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "SORT_ORDER_UNSPECIFIED": .sortOrderUnspecified
            case "SORT_ORDER_NONE": .sortOrderNone
            case "SORT_ORDER_ASCENDING": .sortOrderAscending
            case "SORT_ORDER_DESCENDING": .sortOrderDescending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .sortOrderUnspecified: "SORT_ORDER_UNSPECIFIED"
        case .sortOrderNone: "SORT_ORDER_NONE"
        case .sortOrderAscending: "SORT_ORDER_ASCENDING"
        case .sortOrderDescending: "SORT_ORDER_DESCENDING"
        case .other(let value): value
        }
    }
}

extension Google.CloudLogging.SortOrderParameter {
    public enum SortOrderDirection: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case sortOrderUnspecified
        case sortOrderNone
        case sortOrderAscending
        case sortOrderDescending
        case other(String)
    }
}
