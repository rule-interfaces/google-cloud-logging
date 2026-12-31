public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SavedQuery: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        @Named("loggingQuery")
        public var loggingQuery: Google.CloudLogging.LoggingQuery?
        public var name: String?
        @Named("opsAnalyticsQuery")
        public var opsAnalyticsQuery: Google.CloudLogging.OpsAnalyticsQuery?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var visibility: Google.CloudLogging.SavedQuery.Visibility?

        @inline(never)
        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            loggingQuery: Google.CloudLogging.LoggingQuery? = nil,
            name: String? = nil,
            opsAnalyticsQuery: Google.CloudLogging.OpsAnalyticsQuery? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            visibility: Google.CloudLogging.SavedQuery.Visibility? = nil
        ) {
            self.createTime = createTime
            self.description = description
            self.displayName = displayName
            self.loggingQuery = loggingQuery
            self.name = name
            self.opsAnalyticsQuery = opsAnalyticsQuery
            self.updateTime = updateTime
            self.visibility = visibility
        }
    }
}

extension Google.CloudLogging.SavedQuery.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VISIBILITY_UNSPECIFIED": .visibilityUnspecified
            case "PRIVATE": .`private`
            case "SHARED": .shared
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .visibilityUnspecified: "VISIBILITY_UNSPECIFIED"
        case .`private`: "PRIVATE"
        case .shared: "SHARED"
        case .other(let value): value
        }
    }
}

extension Google.CloudLogging.SavedQuery {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case visibilityUnspecified
        case `private`
        case shared
        case other(String)
    }
}
