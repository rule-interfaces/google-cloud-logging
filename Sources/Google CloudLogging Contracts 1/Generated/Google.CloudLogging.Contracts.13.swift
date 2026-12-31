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

extension GoogleCloudLoggingContracts1.BillingAccounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sinks: Sinks.Interface, Sendable {
        public protocol Interface {
            func list(
                billingAccountId: String,
                _ query: GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.ListQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListSinksResponse
            func create(
                billingAccountId: String,
                _ query: GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.CreateQuery,
                _ request: GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.Create
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink
            func get(
                billingAccountId: String,
                sinkId: String,
                _ query: GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.GetQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink
            func replace(
                billingAccountId: String,
                sinkId: String,
                _ query: GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.ReplaceQuery,
                _ request: GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.Replace
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink
            func update(
                billingAccountId: String,
                sinkId: String,
                _ query: GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.UpdateQuery,
                _ request: GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.Update
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink
            func delete(billingAccountId: String, sinkId: String) async throws(Google.CloudLogging.Failure)
        }
    }
}

extension GoogleCloudLoggingContracts1.BillingAccounts.Sinks: HTTP.Interface {}

extension GoogleCloudLoggingContracts1.BillingAccounts.Sinks.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/billingAccounts"
        \.billingAccountId
        "sinks"
        HTTP.Query.form(GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.ListQuery.self)
    }
}

extension GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/billingAccounts"
        \.billingAccountId
        "sinks"
        HTTP.Query.form(GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.CreateQuery.self)
        HTTP.Body.json(GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.Create.self)
    }
}

extension GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/billingAccounts"
        \.billingAccountId
        "sinks"
        \.sinkId
        HTTP.Query.form(GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.GetQuery.self)
    }
}

extension GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Replace: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "v2/billingAccounts"
        \.billingAccountId
        "sinks"
        \.sinkId
        HTTP.Query.form(GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.ReplaceQuery.self)
        HTTP.Body.json(GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.Replace.self)
    }
}

extension GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2/billingAccounts"
        \.billingAccountId
        "sinks"
        \.sinkId
        HTTP.Query.form(GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.Update.self)
    }
}

extension GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/billingAccounts"
        \.billingAccountId
        "sinks"
        \.sinkId
    }
}

extension GoogleCloudLoggingContracts1.BillingAccounts.Sinks {
    public enum Request {}
}

extension GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request {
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

extension GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request {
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

extension GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request {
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
        public var outputVersionFormat: GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.Create.OutputVersionFormat?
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
            outputVersionFormat: GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.Create.OutputVersionFormat? = nil,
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

extension GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request {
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

extension GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request {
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
        public var outputVersionFormat: GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.Replace.OutputVersionFormat?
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
            outputVersionFormat: GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.Replace.OutputVersionFormat? = nil,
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

extension GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request {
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

extension GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request {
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
        public var outputVersionFormat: GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.Update.OutputVersionFormat?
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
            outputVersionFormat: GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.Update.OutputVersionFormat? = nil,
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

extension GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.Create.OutputVersionFormat {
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

extension GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.Create {
    public enum OutputVersionFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case versionFormatUnspecified
        case v2
        case v1
        case other(String)
    }
}

extension GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.Replace.OutputVersionFormat {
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

extension GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.Replace {
    public enum OutputVersionFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case versionFormatUnspecified
        case v2
        case v1
        case other(String)
    }
}

extension GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.Update.OutputVersionFormat {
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

extension GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.Update {
    public enum OutputVersionFormat: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case versionFormatUnspecified
        case v2
        case v1
        case other(String)
    }
}
