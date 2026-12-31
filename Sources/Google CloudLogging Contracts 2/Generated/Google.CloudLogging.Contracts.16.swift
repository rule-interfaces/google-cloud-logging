public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_CloudLogging_Types
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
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

extension GoogleCloudLoggingContracts2.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sinks: Sinks.Interface, Sendable {
        public protocol Interface {
            func list(
                organizationId: String,
                _ query: GoogleCloudLoggingContracts2.Organizations.Sinks.Request.ListQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListSinksResponse
            func create(
                organizationId: String,
                _ query: GoogleCloudLoggingContracts2.Organizations.Sinks.Request.CreateQuery,
                _ request: GoogleCloudLoggingContracts2.Organizations.Sinks.Request.Create
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink
            func get(
                organizationId: String,
                sinkId: String,
                _ query: GoogleCloudLoggingContracts2.Organizations.Sinks.Request.GetQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink
            func replace(
                organizationId: String,
                sinkId: String,
                _ query: GoogleCloudLoggingContracts2.Organizations.Sinks.Request.ReplaceQuery,
                _ request: GoogleCloudLoggingContracts2.Organizations.Sinks.Request.Replace
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink
            func update(
                organizationId: String,
                sinkId: String,
                _ query: GoogleCloudLoggingContracts2.Organizations.Sinks.Request.UpdateQuery,
                _ request: GoogleCloudLoggingContracts2.Organizations.Sinks.Request.Update
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink
            func delete(organizationId: String, sinkId: String) async throws(Google.CloudLogging.Failure)
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Sinks: HTTP.Interface {}

extension GoogleCloudLoggingContracts2.Organizations.Sinks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/organizations"
        \.organizationId
        "sinks"
        HTTP.Query.form(GoogleCloudLoggingContracts2.Organizations.Sinks.Request.ListQuery.self)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Sinks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/organizations"
        \.organizationId
        "sinks"
        HTTP.Query.form(GoogleCloudLoggingContracts2.Organizations.Sinks.Request.CreateQuery.self)
        HTTP.Body.json(GoogleCloudLoggingContracts2.Organizations.Sinks.Request.Create.self)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Sinks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/organizations"
        \.organizationId
        "sinks"
        \.sinkId
        HTTP.Query.form(GoogleCloudLoggingContracts2.Organizations.Sinks.Request.GetQuery.self)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Sinks.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/organizations"
        \.organizationId
        "sinks"
        \.sinkId
        HTTP.Query.form(GoogleCloudLoggingContracts2.Organizations.Sinks.Request.ReplaceQuery.self)
        HTTP.Body.json(GoogleCloudLoggingContracts2.Organizations.Sinks.Request.Replace.self)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Sinks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2/organizations"
        \.organizationId
        "sinks"
        \.sinkId
        HTTP.Query.form(GoogleCloudLoggingContracts2.Organizations.Sinks.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleCloudLoggingContracts2.Organizations.Sinks.Request.Update.self)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Sinks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/organizations"
        \.organizationId
        "sinks"
        \.sinkId
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Sinks {
    public enum Request {}
}

extension GoogleCloudLoggingContracts2.Organizations.Sinks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.filter = filter
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Sinks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("customWriterIdentity")
        public var customWriterIdentity: String?
        @Named("uniqueWriterIdentity")
        public var uniqueWriterIdentity: Bool?
        public var fields: String?

        public init(customWriterIdentity: String? = nil, uniqueWriterIdentity: Bool? = nil, fields: String? = nil) {
            self.customWriterIdentity = customWriterIdentity
            self.uniqueWriterIdentity = uniqueWriterIdentity
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Sinks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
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
        public var outputVersionFormat: GoogleCloudLoggingContracts2.Organizations.Sinks.Request.Create.OutputVersionFormat?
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
            outputVersionFormat: GoogleCloudLoggingContracts2.Organizations.Sinks.Request.Create.OutputVersionFormat? = nil,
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

extension GoogleCloudLoggingContracts2.Organizations.Sinks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Sinks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ReplaceQuery: Hashable, Sendable, Form.Coded {
        @Named("customWriterIdentity")
        public var customWriterIdentity: String?
        @Named("uniqueWriterIdentity")
        public var uniqueWriterIdentity: Bool?
        @Named("updateMask")
        public var updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(customWriterIdentity: String? = nil, uniqueWriterIdentity: Bool? = nil, updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, fields: String? = nil) {
            self.customWriterIdentity = customWriterIdentity
            self.uniqueWriterIdentity = uniqueWriterIdentity
            self.updateMask = updateMask
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Sinks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Replace: Hashable, Sendable, JSON.Coded {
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
        public var outputVersionFormat: GoogleCloudLoggingContracts2.Organizations.Sinks.Request.Replace.OutputVersionFormat?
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
            outputVersionFormat: GoogleCloudLoggingContracts2.Organizations.Sinks.Request.Replace.OutputVersionFormat? = nil,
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

extension GoogleCloudLoggingContracts2.Organizations.Sinks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("customWriterIdentity")
        public var customWriterIdentity: String?
        @Named("uniqueWriterIdentity")
        public var uniqueWriterIdentity: Bool?
        @Named("updateMask")
        public var updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(customWriterIdentity: String? = nil, uniqueWriterIdentity: Bool? = nil, updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, fields: String? = nil) {
            self.customWriterIdentity = customWriterIdentity
            self.uniqueWriterIdentity = uniqueWriterIdentity
            self.updateMask = updateMask
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Sinks.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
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
        public var outputVersionFormat: GoogleCloudLoggingContracts2.Organizations.Sinks.Request.Update.OutputVersionFormat?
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
            outputVersionFormat: GoogleCloudLoggingContracts2.Organizations.Sinks.Request.Update.OutputVersionFormat? = nil,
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

extension GoogleCloudLoggingContracts2.Organizations.Sinks.Request.Create.OutputVersionFormat {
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

extension GoogleCloudLoggingContracts2.Organizations.Sinks.Request.Create {
    public enum OutputVersionFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case versionFormatUnspecified
        case v2
        case v1
        case other(String)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Sinks.Request.Replace.OutputVersionFormat {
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

extension GoogleCloudLoggingContracts2.Organizations.Sinks.Request.Replace {
    public enum OutputVersionFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case versionFormatUnspecified
        case v2
        case v1
        case other(String)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Sinks.Request.Update.OutputVersionFormat {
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

extension GoogleCloudLoggingContracts2.Organizations.Sinks.Request.Update {
    public enum OutputVersionFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case versionFormatUnspecified
        case v2
        case v1
        case other(String)
    }
}
