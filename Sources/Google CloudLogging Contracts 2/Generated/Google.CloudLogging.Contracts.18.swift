public import Google_CloudLogging_Types
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GoogleCloudLoggingContracts2.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct CmekSettings: CmekSettings.Interface, Sendable {
        public protocol Interface {
            func get(projectId: String) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.CmekSettings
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
    }
}
