public import Coder
import Coder_Macros
public import Form
public import Form_Macros
public import Google_CloudLogging_Types
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleCloudLoggingContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Entries: Entries.Interface, Sendable {
        public protocol Interface {
            func copy(
                _ query: GoogleCloudLoggingContracts1.Entries.Request.CopyQuery,
                _ request: GoogleCloudLoggingContracts1.Entries.Request.Copy
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation
            func list(
                _ query: GoogleCloudLoggingContracts1.Entries.Request.ListQuery,
                _ request: GoogleCloudLoggingContracts1.Entries.Request.List
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListLogEntriesResponse
            func tail(
                _ query: GoogleCloudLoggingContracts1.Entries.Request.TailQuery,
                _ request: GoogleCloudLoggingContracts1.Entries.Request.Tail
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.TailLogEntriesResponse
            func write(
                _ query: GoogleCloudLoggingContracts1.Entries.Request.WriteQuery,
                _ request: GoogleCloudLoggingContracts1.Entries.Request.Write
            ) async throws(Google.CloudLogging.Failure) -> JSON
        }
    }
}

extension GoogleCloudLoggingContracts1.Entries: HTTP.Interface {}

extension GoogleCloudLoggingContracts1.Entries.Copy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/entries:copy"
        HTTP.Query.form(GoogleCloudLoggingContracts1.Entries.Request.CopyQuery.self)
        HTTP.Body.json(GoogleCloudLoggingContracts1.Entries.Request.Copy.self)
    }
}

extension GoogleCloudLoggingContracts1.Entries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/entries:list"
        HTTP.Query.form(GoogleCloudLoggingContracts1.Entries.Request.ListQuery.self)
        HTTP.Body.json(GoogleCloudLoggingContracts1.Entries.Request.List.self)
    }
}

extension GoogleCloudLoggingContracts1.Entries.Tail: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/entries:tail"
        HTTP.Query.form(GoogleCloudLoggingContracts1.Entries.Request.TailQuery.self)
        HTTP.Body.json(GoogleCloudLoggingContracts1.Entries.Request.Tail.self)
    }
}

extension GoogleCloudLoggingContracts1.Entries.Write: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/entries:write"
        HTTP.Query.form(GoogleCloudLoggingContracts1.Entries.Request.WriteQuery.self)
        HTTP.Body.json(GoogleCloudLoggingContracts1.Entries.Request.Write.self)
    }
}

extension GoogleCloudLoggingContracts1.Entries {
    public enum Request {}
}

extension GoogleCloudLoggingContracts1.Entries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CopyQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts1.Entries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Copy: Hashable, Sendable, JSON.Coded {
        public var destination: String?
        public var filter: String?
        public var name: String?

        public init(destination: String? = nil, filter: String? = nil, name: String? = nil) {
            self.destination = destination
            self.filter = filter
            self.name = name
        }
    }
}

extension GoogleCloudLoggingContracts1.Entries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts1.Entries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        @Named("resourceNames")
        public var resourceNames: [String]
        public var filter: String?
        @Named("orderBy")
        public var orderBy: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("projectIds")
        public var projectIds: [String]?

        public init(resourceNames: [String], filter: String? = nil, orderBy: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, projectIds: [String]? = nil) {
            self.resourceNames = resourceNames
            self.filter = filter
            self.orderBy = orderBy
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.projectIds = projectIds
        }
    }
}

extension GoogleCloudLoggingContracts1.Entries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct TailQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts1.Entries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Tail: Hashable, Sendable, JSON.Coded {
        @Named("resourceNames")
        public var resourceNames: [String]
        @Named("bufferWindow")
        public var bufferWindow: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        public var filter: String?

        public init(resourceNames: [String], bufferWindow: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil, filter: String? = nil) {
            self.resourceNames = resourceNames
            self.bufferWindow = bufferWindow
            self.filter = filter
        }
    }
}

extension GoogleCloudLoggingContracts1.Entries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct WriteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts1.Entries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Write: Hashable, Sendable, JSON.Coded {
        public var entries: [Google.CloudLogging.LogEntry]
        @Named("dryRun")
        public var dryRun: Bool?
        public var labels: [String: String]?
        @Named("logName")
        public var logName: String?
        @Named("partialSuccess")
        public var partialSuccess: Bool?
        public var resource: Google.CloudLogging.MonitoredResource?

        public init(
            entries: [Google.CloudLogging.LogEntry],
            dryRun: Bool? = nil,
            labels: [String: String]? = nil,
            logName: String? = nil,
            partialSuccess: Bool? = nil,
            resource: Google.CloudLogging.MonitoredResource? = nil
        ) {
            self.entries = entries
            self.dryRun = dryRun
            self.labels = labels
            self.logName = logName
            self.partialSuccess = partialSuccess
            self.resource = resource
        }
    }
}
