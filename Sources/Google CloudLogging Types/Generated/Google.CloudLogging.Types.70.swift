import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VirtualField: Hashable, Sendable, JSON.Coded {
        @Named("underlyingFieldSources")
        public var underlyingFieldSources: [Google.CloudLogging.FieldSource]?
        @Named("virtualFieldType")
        public var virtualFieldType: Google.CloudLogging.VirtualField.VirtualFieldType?

        public init(underlyingFieldSources: [Google.CloudLogging.FieldSource]? = nil, virtualFieldType: Google.CloudLogging.VirtualField.VirtualFieldType? = nil) {
            self.underlyingFieldSources = underlyingFieldSources
            self.virtualFieldType = virtualFieldType
        }
    }
}

extension Google.CloudLogging.VirtualField.VirtualFieldType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VIRTUAL_FIELD_TYPE_UNSPECIFIED": .virtualFieldTypeUnspecified
            case "COALESCE": .coalesce
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .virtualFieldTypeUnspecified: "VIRTUAL_FIELD_TYPE_UNSPECIFIED"
        case .coalesce: "COALESCE"
        case .other(let value): value
        }
    }
}

extension Google.CloudLogging.VirtualField {
    public enum VirtualFieldType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case virtualFieldTypeUnspecified
        case coalesce
        case other(String)
    }
}
