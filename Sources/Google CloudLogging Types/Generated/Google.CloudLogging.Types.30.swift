public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DefaultSinkConfig: Hashable, Sendable, JSON.Coded {
        public var exclusions: [Google.CloudLogging.LogExclusion]?
        public var filter: String?
        public var mode: Google.CloudLogging.DefaultSinkConfig.Mode?

        public init(exclusions: [Google.CloudLogging.LogExclusion]? = nil, filter: String? = nil, mode: Google.CloudLogging.DefaultSinkConfig.Mode? = nil) {
            self.exclusions = exclusions
            self.filter = filter
            self.mode = mode
        }
    }
}

extension Google.CloudLogging.DefaultSinkConfig.Mode {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "FILTER_WRITE_MODE_UNSPECIFIED": .filterWriteModeUnspecified
            case "APPEND": .append
            case "OVERWRITE": .overwrite
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .filterWriteModeUnspecified: "FILTER_WRITE_MODE_UNSPECIFIED"
        case .append: "APPEND"
        case .overwrite: "OVERWRITE"
        case .other(let value): value
        }
    }
}

extension Google.CloudLogging.DefaultSinkConfig {
    public enum Mode: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case filterWriteModeUnspecified
        case append
        case overwrite
        case other(String)
    }
}
