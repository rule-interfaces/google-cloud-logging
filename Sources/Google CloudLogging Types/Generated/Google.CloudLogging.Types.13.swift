public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IndexConfig: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("fieldPath")
        public var fieldPath: String?
        public var type: Google.CloudLogging.IndexConfig.TypeValue?

        public init(createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil, fieldPath: String? = nil, type: Google.CloudLogging.IndexConfig.TypeValue? = nil) {
            self.createTime = createTime
            self.fieldPath = fieldPath
            self.type = type
        }
    }
}

extension Google.CloudLogging.IndexConfig.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "INDEX_TYPE_UNSPECIFIED": .indexTypeUnspecified
            case "INDEX_TYPE_STRING": .indexTypeString
            case "INDEX_TYPE_INTEGER": .indexTypeInteger
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .indexTypeUnspecified: "INDEX_TYPE_UNSPECIFIED"
        case .indexTypeString: "INDEX_TYPE_STRING"
        case .indexTypeInteger: "INDEX_TYPE_INTEGER"
        case .other(let value): value
        }
    }
}

extension Google.CloudLogging.IndexConfig {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case indexTypeUnspecified
        case indexTypeString
        case indexTypeInteger
        case other(String)
    }
}
