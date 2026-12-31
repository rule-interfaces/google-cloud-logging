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
    public struct Exclusions: Exclusions.Interface, Sendable {
        public protocol Interface {
            func list(
                organizationId: String,
                _ query: GoogleCloudLoggingContracts2.Organizations.Exclusions.Request.ListQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListExclusionsResponse
            func create(
                organizationId: String,
                _ query: GoogleCloudLoggingContracts2.Organizations.Exclusions.Request.CreateQuery,
                _ request: GoogleCloudLoggingContracts2.Organizations.Exclusions.Request.Create
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogExclusion
            func get(
                organizationId: String,
                exclusionId: String,
                _ query: GoogleCloudLoggingContracts2.Organizations.Exclusions.Request.GetQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogExclusion
            func update(
                organizationId: String,
                exclusionId: String,
                _ query: GoogleCloudLoggingContracts2.Organizations.Exclusions.Request.UpdateQuery,
                _ request: GoogleCloudLoggingContracts2.Organizations.Exclusions.Request.Update
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogExclusion
            func delete(organizationId: String, exclusionId: String) async throws(Google.CloudLogging.Failure)
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Exclusions: HTTP.Interface {}

extension GoogleCloudLoggingContracts2.Organizations.Exclusions.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/organizations"
        \.organizationId
        "exclusions"
        HTTP.Query.form(GoogleCloudLoggingContracts2.Organizations.Exclusions.Request.ListQuery.self)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Exclusions.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/organizations"
        \.organizationId
        "exclusions"
        HTTP.Query.form(GoogleCloudLoggingContracts2.Organizations.Exclusions.Request.CreateQuery.self)
        HTTP.Body.json(GoogleCloudLoggingContracts2.Organizations.Exclusions.Request.Create.self)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Exclusions.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/organizations"
        \.organizationId
        "exclusions"
        \.exclusionId
        HTTP.Query.form(GoogleCloudLoggingContracts2.Organizations.Exclusions.Request.GetQuery.self)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Exclusions.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2/organizations"
        \.organizationId
        "exclusions"
        \.exclusionId
        HTTP.Query.form(GoogleCloudLoggingContracts2.Organizations.Exclusions.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleCloudLoggingContracts2.Organizations.Exclusions.Request.Update.self)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Exclusions.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/organizations"
        \.organizationId
        "exclusions"
        \.exclusionId
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Exclusions {
    public enum Request {}
}

extension GoogleCloudLoggingContracts2.Organizations.Exclusions.Request {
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

extension GoogleCloudLoggingContracts2.Organizations.Exclusions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Exclusions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var disabled: Bool?
        public var filter: String?
        public var name: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            disabled: Bool? = nil,
            filter: String? = nil,
            name: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.description = description
            self.disabled = disabled
            self.filter = filter
            self.name = name
            self.updateTime = updateTime
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Exclusions.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Exclusions.Request {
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

extension GoogleCloudLoggingContracts2.Organizations.Exclusions.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var disabled: Bool?
        public var filter: String?
        public var name: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            disabled: Bool? = nil,
            filter: String? = nil,
            name: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.description = description
            self.disabled = disabled
            self.filter = filter
            self.name = name
            self.updateTime = updateTime
        }
    }
}
