public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogMetric: Hashable, Sendable, JSON.Coded {
        @Named("bucketName")
        public var bucketName: String?
        @Named("bucketOptions")
        public var bucketOptions: Google.CloudLogging.BucketOptions?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var disabled: Bool?
        public var filter: String?
        @Named("labelExtractors")
        public var labelExtractors: [String: String]?
        @Named("metricDescriptor")
        public var metricDescriptor: Google.CloudLogging.MetricDescriptor?
        public var name: String?
        @Named("resourceName")
        public var resourceName: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("valueExtractor")
        public var valueExtractor: String?
        public var version: Google.CloudLogging.LogMetric.Version?

        public init(
            bucketName: String? = nil,
            bucketOptions: Google.CloudLogging.BucketOptions? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            disabled: Bool? = nil,
            filter: String? = nil,
            labelExtractors: [String: String]? = nil,
            metricDescriptor: Google.CloudLogging.MetricDescriptor? = nil,
            name: String? = nil,
            resourceName: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            valueExtractor: String? = nil,
            version: Google.CloudLogging.LogMetric.Version? = nil
        ) {
            self.bucketName = bucketName
            self.bucketOptions = bucketOptions
            self.createTime = createTime
            self.description = description
            self.disabled = disabled
            self.filter = filter
            self.labelExtractors = labelExtractors
            self.metricDescriptor = metricDescriptor
            self.name = name
            self.resourceName = resourceName
            self.updateTime = updateTime
            self.valueExtractor = valueExtractor
            self.version = version
        }
    }
}

extension Google.CloudLogging.LogMetric.Version {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "V2": .v2
            case "V1": .v1
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .v2: "V2"
        case .v1: "V1"
        case .other(let value): value
        }
    }
}

extension Google.CloudLogging.LogMetric {
    public enum Version: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case v2
        case v1
        case other(String)
    }
}
