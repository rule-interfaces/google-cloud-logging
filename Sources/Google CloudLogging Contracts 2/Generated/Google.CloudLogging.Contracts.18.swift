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

extension GoogleCloudLoggingContracts2.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CmekSettings: CmekSettings.Interface, Sendable {
        public protocol Interface {
            func get(projectId: String, _ query: GoogleCloudLoggingContracts2.Projects.CmekSettings.Request.GetQuery) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.CmekSettings
        }
    }
}

extension GoogleCloudLoggingContracts2.Projects.CmekSettings: HTTP.Interface {}

extension GoogleCloudLoggingContracts2.Projects.CmekSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/projects"
        \.projectId
        "cmekSettings"
        HTTP.Query.form(GoogleCloudLoggingContracts2.Projects.CmekSettings.Request.GetQuery.self)
    }
}

extension GoogleCloudLoggingContracts2.Projects.CmekSettings {
    public enum Request {}
}

extension GoogleCloudLoggingContracts2.Projects.CmekSettings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}
