import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MetricDescriptor: Hashable, Sendable, JSON.Coded {
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        public var labels: [Google.CloudLogging.LabelDescriptor]?
        @Named("launchStage")
        public var launchStage: Google.CloudLogging.MetricDescriptor.LaunchStage?
        public var metadata: Google.CloudLogging.MetricDescriptorMetadata?
        @Named("metricKind")
        public var metricKind: Google.CloudLogging.MetricDescriptor.MetricKind?
        @Named("monitoredResourceTypes")
        public var monitoredResourceTypes: [String]?
        public var name: String?
        public var type: String?
        public var unit: String?
        @Named("valueType")
        public var valueType: Google.CloudLogging.MetricDescriptor.ValueType?

        public init(
            description: String? = nil,
            displayName: String? = nil,
            labels: [Google.CloudLogging.LabelDescriptor]? = nil,
            launchStage: Google.CloudLogging.MetricDescriptor.LaunchStage? = nil,
            metadata: Google.CloudLogging.MetricDescriptorMetadata? = nil,
            metricKind: Google.CloudLogging.MetricDescriptor.MetricKind? = nil,
            monitoredResourceTypes: [String]? = nil,
            name: String? = nil,
            type: String? = nil,
            unit: String? = nil,
            valueType: Google.CloudLogging.MetricDescriptor.ValueType? = nil
        ) {
            self.description = description
            self.displayName = displayName
            self.labels = labels
            self.launchStage = launchStage
            self.metadata = metadata
            self.metricKind = metricKind
            self.monitoredResourceTypes = monitoredResourceTypes
            self.name = name
            self.type = type
            self.unit = unit
            self.valueType = valueType
        }
    }
}

extension Google.CloudLogging.MetricDescriptor.LaunchStage {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LAUNCH_STAGE_UNSPECIFIED": .launchStageUnspecified
            case "UNIMPLEMENTED": .unimplemented
            case "PRELAUNCH": .prelaunch
            case "EARLY_ACCESS": .earlyAccess
            case "ALPHA": .alpha
            case "BETA": .beta
            case "GA": .ga
            case "DEPRECATED": .deprecated
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .launchStageUnspecified: "LAUNCH_STAGE_UNSPECIFIED"
        case .unimplemented: "UNIMPLEMENTED"
        case .prelaunch: "PRELAUNCH"
        case .earlyAccess: "EARLY_ACCESS"
        case .alpha: "ALPHA"
        case .beta: "BETA"
        case .ga: "GA"
        case .deprecated: "DEPRECATED"
        case .other(let value): value
        }
    }
}

extension Google.CloudLogging.MetricDescriptor.MetricKind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "METRIC_KIND_UNSPECIFIED": .metricKindUnspecified
            case "GAUGE": .gauge
            case "DELTA": .delta
            case "CUMULATIVE": .cumulative
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .metricKindUnspecified: "METRIC_KIND_UNSPECIFIED"
        case .gauge: "GAUGE"
        case .delta: "DELTA"
        case .cumulative: "CUMULATIVE"
        case .other(let value): value
        }
    }
}

extension Google.CloudLogging.MetricDescriptor.ValueType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VALUE_TYPE_UNSPECIFIED": .valueTypeUnspecified
            case "BOOL": .bool
            case "INT64": .int64
            case "DOUBLE": .double
            case "STRING": .string
            case "DISTRIBUTION": .distribution
            case "MONEY": .money
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .valueTypeUnspecified: "VALUE_TYPE_UNSPECIFIED"
        case .bool: "BOOL"
        case .int64: "INT64"
        case .double: "DOUBLE"
        case .string: "STRING"
        case .distribution: "DISTRIBUTION"
        case .money: "MONEY"
        case .other(let value): value
        }
    }
}

extension Google.CloudLogging.MetricDescriptor {
    public enum LaunchStage: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case launchStageUnspecified
        case unimplemented
        case prelaunch
        case earlyAccess
        case alpha
        case beta
        case ga
        case deprecated
        case other(String)
    }
}

extension Google.CloudLogging.MetricDescriptor {
    public enum MetricKind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case metricKindUnspecified
        case gauge
        case delta
        case cumulative
        case other(String)
    }
}

extension Google.CloudLogging.MetricDescriptor {
    public enum ValueType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case valueTypeUnspecified
        case bool
        case int64
        case double
        case string
        case distribution
        case money
        case other(String)
    }
}
