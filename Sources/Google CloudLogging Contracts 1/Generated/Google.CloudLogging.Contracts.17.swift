public import Form
public import Form_Macros
public import Google_CloudLogging_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GoogleCloudLoggingContracts1.Folders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CmekSettings: CmekSettings.Interface, Sendable {
        public protocol Interface {
            func get(folderId: String, _ query: GoogleCloudLoggingContracts1.Folders.CmekSettings.Request.GetQuery) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.CmekSettings
        }
    }
}

extension GoogleCloudLoggingContracts1.Folders.CmekSettings: HTTP.Interface {}

extension GoogleCloudLoggingContracts1.Folders.CmekSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/folders"
        \.folderId
        "cmekSettings"
        HTTP.Query.form(GoogleCloudLoggingContracts1.Folders.CmekSettings.Request.GetQuery.self)
    }
}

extension GoogleCloudLoggingContracts1.Folders.CmekSettings {
    public enum Request {}
}

extension GoogleCloudLoggingContracts1.Folders.CmekSettings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}
