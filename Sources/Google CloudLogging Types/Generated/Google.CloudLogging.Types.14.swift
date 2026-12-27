public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogBucket: Hashable, Sendable, JSON.Coded {
        @Named("analyticsEnabled")
        public var analyticsEnabled: Bool?
        @Named("cmekSettings")
        public var cmekSettings: Google.CloudLogging.CmekSettings?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("indexConfigs")
        public var indexConfigs: [Google.CloudLogging.IndexConfig]?
        @Named("lifecycleState")
        public var lifecycleState: Google.CloudLogging.LogBucket.LifecycleState?
        public var locked: Bool?
        public var name: String?
        @Named("restrictedFields")
        public var restrictedFields: [String]?
        @Named("retentionDays")
        public var retentionDays: Int32?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            analyticsEnabled: Bool? = nil,
            cmekSettings: Google.CloudLogging.CmekSettings? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            indexConfigs: [Google.CloudLogging.IndexConfig]? = nil,
            lifecycleState: Google.CloudLogging.LogBucket.LifecycleState? = nil,
            locked: Bool? = nil,
            name: String? = nil,
            restrictedFields: [String]? = nil,
            retentionDays: Int32? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.analyticsEnabled = analyticsEnabled
            self.cmekSettings = cmekSettings
            self.createTime = createTime
            self.description = description
            self.indexConfigs = indexConfigs
            self.lifecycleState = lifecycleState
            self.locked = locked
            self.name = name
            self.restrictedFields = restrictedFields
            self.retentionDays = retentionDays
            self.updateTime = updateTime
        }
    }
}

extension Google.CloudLogging.LogBucket.LifecycleState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LIFECYCLE_STATE_UNSPECIFIED": .lifecycleStateUnspecified
            case "ACTIVE": .active
            case "DELETE_REQUESTED": .deleteRequested
            case "UPDATING": .updating
            case "CREATING": .creating
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lifecycleStateUnspecified: "LIFECYCLE_STATE_UNSPECIFIED"
        case .active: "ACTIVE"
        case .deleteRequested: "DELETE_REQUESTED"
        case .updating: "UPDATING"
        case .creating: "CREATING"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension Google.CloudLogging.LogBucket {
    public enum LifecycleState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lifecycleStateUnspecified
        case active
        case deleteRequested
        case updating
        case creating
        case failed
        case other(String)
    }
}
