public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_CloudLogging_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GoogleCloudLoggingContracts2.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Metrics: Metrics.Interface, Sendable {
        public protocol Interface {
            func list(
                projectId: String,
                _ query: GoogleCloudLoggingContracts2.Projects.Metrics.Request.ListQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListLogMetricsResponse
            func create(
                projectId: String,
                _ query: GoogleCloudLoggingContracts2.Projects.Metrics.Request.CreateQuery,
                _ request: GoogleCloudLoggingContracts2.Projects.Metrics.Request.Create
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogMetric
            func get(
                projectId: String,
                metricId: String,
                _ query: GoogleCloudLoggingContracts2.Projects.Metrics.Request.GetQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogMetric
            func replace(
                projectId: String,
                metricId: String,
                _ query: GoogleCloudLoggingContracts2.Projects.Metrics.Request.ReplaceQuery,
                _ request: GoogleCloudLoggingContracts2.Projects.Metrics.Request.Replace
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogMetric
            func delete(projectId: String, metricId: String) async throws(Google.CloudLogging.Failure)
        }
    }
}

extension GoogleCloudLoggingContracts2.Projects.Metrics: HTTP.Interface {}

extension GoogleCloudLoggingContracts2.Projects.Metrics.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/projects"
        \.projectId
        "metrics"
        HTTP.Query.form(GoogleCloudLoggingContracts2.Projects.Metrics.Request.ListQuery.self)
    }
}

extension GoogleCloudLoggingContracts2.Projects.Metrics.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/projects"
        \.projectId
        "metrics"
        HTTP.Query.form(GoogleCloudLoggingContracts2.Projects.Metrics.Request.CreateQuery.self)
        HTTP.Body.json(GoogleCloudLoggingContracts2.Projects.Metrics.Request.Create.self)
    }
}

extension GoogleCloudLoggingContracts2.Projects.Metrics.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/projects"
        \.projectId
        "metrics"
        \.metricId
        HTTP.Query.form(GoogleCloudLoggingContracts2.Projects.Metrics.Request.GetQuery.self)
    }
}

extension GoogleCloudLoggingContracts2.Projects.Metrics.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/projects"
        \.projectId
        "metrics"
        \.metricId
        HTTP.Query.form(GoogleCloudLoggingContracts2.Projects.Metrics.Request.ReplaceQuery.self)
        HTTP.Body.json(GoogleCloudLoggingContracts2.Projects.Metrics.Request.Replace.self)
    }
}

extension GoogleCloudLoggingContracts2.Projects.Metrics.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/projects"
        \.projectId
        "metrics"
        \.metricId
    }
}

extension GoogleCloudLoggingContracts2.Projects.Metrics {
    public enum Request {}
}

extension GoogleCloudLoggingContracts2.Projects.Metrics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts2.Projects.Metrics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts2.Projects.Metrics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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
        public var version: GoogleCloudLoggingContracts2.Projects.Metrics.Request.Create.Version?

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
            version: GoogleCloudLoggingContracts2.Projects.Metrics.Request.Create.Version? = nil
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

extension GoogleCloudLoggingContracts2.Projects.Metrics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts2.Projects.Metrics.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts2.Projects.Metrics.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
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
        public var version: GoogleCloudLoggingContracts2.Projects.Metrics.Request.Replace.Version?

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
            version: GoogleCloudLoggingContracts2.Projects.Metrics.Request.Replace.Version? = nil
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

extension GoogleCloudLoggingContracts2.Projects.Metrics.Request.Create.Version {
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

extension GoogleCloudLoggingContracts2.Projects.Metrics.Request.Create {
    public enum Version: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case v2
        case v1
        case other(String)
    }
}

extension GoogleCloudLoggingContracts2.Projects.Metrics.Request.Replace.Version {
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

extension GoogleCloudLoggingContracts2.Projects.Metrics.Request.Replace {
    public enum Version: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case v2
        case v1
        case other(String)
    }
}
