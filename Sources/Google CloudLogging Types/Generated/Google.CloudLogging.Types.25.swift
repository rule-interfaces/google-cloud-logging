public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogSink: Hashable, Sendable, JSON.Coded {
        @Named("bigqueryOptions")
        public var bigqueryOptions: Google.CloudLogging.BigQueryOptions?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var destination: String?
        public var disabled: Bool?
        public var exclusions: [Google.CloudLogging.LogExclusion]?
        public var filter: String?
        @Named("includeChildren")
        public var includeChildren: Bool?
        @Named("interceptChildren")
        public var interceptChildren: Bool?
        public var name: String?
        @Named("outputVersionFormat")
        public var outputVersionFormat: Google.CloudLogging.LogSink.OutputVersionFormat?
        @Named("resourceName")
        public var resourceName: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("writerIdentity")
        public var writerIdentity: String?

        public init(
            bigqueryOptions: Google.CloudLogging.BigQueryOptions? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            destination: String? = nil,
            disabled: Bool? = nil,
            exclusions: [Google.CloudLogging.LogExclusion]? = nil,
            filter: String? = nil,
            includeChildren: Bool? = nil,
            interceptChildren: Bool? = nil,
            name: String? = nil,
            outputVersionFormat: Google.CloudLogging.LogSink.OutputVersionFormat? = nil,
            resourceName: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            writerIdentity: String? = nil
        ) {
            self.bigqueryOptions = bigqueryOptions
            self.createTime = createTime
            self.description = description
            self.destination = destination
            self.disabled = disabled
            self.exclusions = exclusions
            self.filter = filter
            self.includeChildren = includeChildren
            self.interceptChildren = interceptChildren
            self.name = name
            self.outputVersionFormat = outputVersionFormat
            self.resourceName = resourceName
            self.updateTime = updateTime
            self.writerIdentity = writerIdentity
        }
    }
}

extension Google.CloudLogging.LogSink.OutputVersionFormat {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VERSION_FORMAT_UNSPECIFIED": .versionFormatUnspecified
            case "V2": .v2
            case "V1": .v1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .versionFormatUnspecified: "VERSION_FORMAT_UNSPECIFIED"
        case .v2: "V2"
        case .v1: "V1"
        case .other(let value): value
        }
    }
}

extension Google.CloudLogging.LogSink {
    public enum OutputVersionFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case versionFormatUnspecified
        case v2
        case v1
        case other(String)
    }
}
