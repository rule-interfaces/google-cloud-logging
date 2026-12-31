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

extension GoogleCloudLoggingContracts1.Folders.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct LogScopes: LogScopes.Interface, Sendable {
        public protocol Interface {
            func list(
                folderId: String,
                locationId: String,
                _ query: GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Request.ListQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListLogScopesResponse
            func create(
                folderId: String,
                locationId: String,
                _ query: GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Request.CreateQuery,
                _ request: GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Request.Create
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogScope
            func get(
                folderId: String,
                locationId: String,
                logScopeId: String,
                _ query: GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Request.GetQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogScope
            func update(
                folderId: String,
                locationId: String,
                logScopeId: String,
                _ query: GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Request.UpdateQuery,
                _ request: GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Request.Update
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogScope
            func delete(folderId: String, locationId: String, logScopeId: String) async throws(Google.CloudLogging.Failure)
        }
    }
}

extension GoogleCloudLoggingContracts1.Folders.Locations.LogScopes: HTTP.Interface {}

extension GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/folders"
        \.folderId
        "locations"
        \.locationId
        "logScopes"
        HTTP.Query.form(GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Request.ListQuery.self)
    }
}

extension GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/folders"
        \.folderId
        "locations"
        \.locationId
        "logScopes"
        HTTP.Query.form(GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Request.CreateQuery.self)
        HTTP.Body.json(GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Request.Create.self)
    }
}

extension GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/folders"
        \.folderId
        "locations"
        \.locationId
        "logScopes"
        \.logScopeId
        HTTP.Query.form(GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Request.GetQuery.self)
    }
}

extension GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2/folders"
        \.folderId
        "locations"
        \.locationId
        "logScopes"
        \.logScopeId
        HTTP.Query.form(GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Request.Update.self)
    }
}

extension GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/folders"
        \.folderId
        "locations"
        \.locationId
        "logScopes"
        \.logScopeId
    }
}

extension GoogleCloudLoggingContracts1.Folders.Locations.LogScopes {
    public enum Request {}
}

extension GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Request {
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

extension GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("logScopeId")
        public var logScopeId: String?
        public var fields: String?

        public init(logScopeId: String? = nil, fields: String? = nil) {
            self.logScopeId = logScopeId
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var name: String?
        @Named("resourceNames")
        public var resourceNames: [String]?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            name: String? = nil,
            resourceNames: [String]? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.description = description
            self.name = name
            self.resourceNames = resourceNames
            self.updateTime = updateTime
        }
    }
}

extension GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("updateMask")
        public var updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, fields: String? = nil) {
            self.updateMask = updateMask
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var name: String?
        @Named("resourceNames")
        public var resourceNames: [String]?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            name: String? = nil,
            resourceNames: [String]? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.description = description
            self.name = name
            self.resourceNames = resourceNames
            self.updateTime = updateTime
        }
    }
}
