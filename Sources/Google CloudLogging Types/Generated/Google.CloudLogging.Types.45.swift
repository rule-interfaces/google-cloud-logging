import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SuppressionInfo: Hashable, Sendable, JSON.Coded {
        public var reason: Google.CloudLogging.SuppressionInfo.Reason?
        @Named("suppressedCount")
        public var suppressedCount: Int32?

        public init(reason: Google.CloudLogging.SuppressionInfo.Reason? = nil, suppressedCount: Int32? = nil) {
            self.reason = reason
            self.suppressedCount = suppressedCount
        }
    }
}

extension Google.CloudLogging.SuppressionInfo.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "REASON_UNSPECIFIED": .reasonUnspecified
            case "RATE_LIMIT": .rateLimit
            case "NOT_CONSUMED": .notConsumed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .reasonUnspecified: "REASON_UNSPECIFIED"
        case .rateLimit: "RATE_LIMIT"
        case .notConsumed: "NOT_CONSUMED"
        case .other(let value): value
        }
    }
}

extension Google.CloudLogging.SuppressionInfo {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case reasonUnspecified
        case rateLimit
        case notConsumed
        case other(String)
    }
}
