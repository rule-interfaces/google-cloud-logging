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

extension GoogleCloudLoggingContracts2.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(organizationId: String, _ query: GoogleCloudLoggingContracts2.Organizations.Settings.Request.GetQuery) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Settings
            func update(
                organizationId: String,
                _ query: GoogleCloudLoggingContracts2.Organizations.Settings.Request.UpdateQuery,
                _ request: GoogleCloudLoggingContracts2.Organizations.Settings.Request.Update
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Settings
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Settings: HTTP.Interface {}

extension GoogleCloudLoggingContracts2.Organizations.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/organizations"
        \.organizationId
        "settings"
        HTTP.Query.form(GoogleCloudLoggingContracts2.Organizations.Settings.Request.GetQuery.self)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Settings.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2/organizations"
        \.organizationId
        "settings"
        HTTP.Query.form(GoogleCloudLoggingContracts2.Organizations.Settings.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleCloudLoggingContracts2.Organizations.Settings.Request.Update.self)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Settings {
    public enum Request {}
}

extension GoogleCloudLoggingContracts2.Organizations.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Settings.Request {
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

extension GoogleCloudLoggingContracts2.Organizations.Settings.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("defaultSinkConfig")
        public var defaultSinkConfig: Google.CloudLogging.DefaultSinkConfig?
        @Named("disableDefaultSink")
        public var disableDefaultSink: Bool?
        @Named("kmsKeyName")
        public var kmsKeyName: String?
        @Named("kmsServiceAccountId")
        public var kmsServiceAccountId: String?
        @Named("loggingServiceAccountId")
        public var loggingServiceAccountId: String?
        public var name: String?
        @Named("storageLocation")
        public var storageLocation: String?

        public init(
            defaultSinkConfig: Google.CloudLogging.DefaultSinkConfig? = nil,
            disableDefaultSink: Bool? = nil,
            kmsKeyName: String? = nil,
            kmsServiceAccountId: String? = nil,
            loggingServiceAccountId: String? = nil,
            name: String? = nil,
            storageLocation: String? = nil
        ) {
            self.defaultSinkConfig = defaultSinkConfig
            self.disableDefaultSink = disableDefaultSink
            self.kmsKeyName = kmsKeyName
            self.kmsServiceAccountId = kmsServiceAccountId
            self.loggingServiceAccountId = loggingServiceAccountId
            self.name = name
            self.storageLocation = storageLocation
        }
    }
}
