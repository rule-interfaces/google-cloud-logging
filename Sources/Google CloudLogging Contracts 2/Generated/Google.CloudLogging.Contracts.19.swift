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
    public struct Settings: Settings.Interface, Sendable {
        public protocol Interface {
            func get(projectId: String, _ query: GoogleCloudLoggingContracts2.Projects.Settings.Request.GetQuery) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Settings
        }
    }
}

extension GoogleCloudLoggingContracts2.Projects.Settings: HTTP.Interface {}

extension GoogleCloudLoggingContracts2.Projects.Settings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/projects"
        \.projectId
        "settings"
        HTTP.Query.form(GoogleCloudLoggingContracts2.Projects.Settings.Request.GetQuery.self)
    }
}

extension GoogleCloudLoggingContracts2.Projects.Settings {
    public enum Request {}
}

extension GoogleCloudLoggingContracts2.Projects.Settings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}
