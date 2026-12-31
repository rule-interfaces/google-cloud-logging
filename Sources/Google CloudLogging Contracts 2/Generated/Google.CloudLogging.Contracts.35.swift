public import Coder
import Coder_Macros
public import Form
public import Form_Macros
public import Google_CloudLogging_Types
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros

extension GoogleCloudLoggingContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CmekSettings: CmekSettings.Interface, Sendable {
        public protocol Interface {
            func get(
                parentType: String,
                parentId: String,
                _ query: GoogleCloudLoggingContracts2.CmekSettings.Request.GetQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.CmekSettings
            func update(
                parentType: String,
                parentId: String,
                _ query: GoogleCloudLoggingContracts2.CmekSettings.Request.UpdateQuery,
                _ request: GoogleCloudLoggingContracts2.CmekSettings.Request.Update
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.CmekSettings
        }
    }
}

extension GoogleCloudLoggingContracts2.CmekSettings: HTTP.Interface {}

extension GoogleCloudLoggingContracts2.CmekSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v2/billingAccounts/{}/cmekSettings", "v2/folders/{}/cmekSettings", "v2/organizations/{}/cmekSettings", "v2/projects/{}/cmekSettings")
        "v2"
        \.parentType
        \.parentId
        "cmekSettings"
        HTTP.Query.form(GoogleCloudLoggingContracts2.CmekSettings.Request.GetQuery.self)
    }
}

extension GoogleCloudLoggingContracts2.CmekSettings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        HTTP.Segments.Except("v2/organizations/{}/cmekSettings")
        "v2"
        \.parentType
        \.parentId
        "cmekSettings"
        HTTP.Query.form(GoogleCloudLoggingContracts2.CmekSettings.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleCloudLoggingContracts2.CmekSettings.Request.Update.self)
    }
}

extension GoogleCloudLoggingContracts2.CmekSettings {
    public enum Request {}
}

extension GoogleCloudLoggingContracts2.CmekSettings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts2.CmekSettings.Request {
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

extension GoogleCloudLoggingContracts2.CmekSettings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("kmsKeyName")
        public var kmsKeyName: String?
        @Named("kmsKeyVersionName")
        public var kmsKeyVersionName: String?
        public var name: String?
        @Named("serviceAccountId")
        public var serviceAccountId: String?

        public init(kmsKeyName: String? = nil, kmsKeyVersionName: String? = nil, name: String? = nil, serviceAccountId: String? = nil) {
            self.kmsKeyName = kmsKeyName
            self.kmsKeyVersionName = kmsKeyVersionName
            self.name = name
            self.serviceAccountId = serviceAccountId
        }
    }
}
