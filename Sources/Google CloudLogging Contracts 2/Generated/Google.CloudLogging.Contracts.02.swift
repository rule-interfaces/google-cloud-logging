import Coder_Macros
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

extension GoogleCloudLoggingContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MonitoredResourceDescriptors: MonitoredResourceDescriptors.Interface, Sendable {
        public protocol Interface {
            func list(
                _ query: GoogleCloudLoggingContracts2.MonitoredResourceDescriptors.Request.ListQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListMonitoredResourceDescriptorsResponse
        }
    }
}

extension GoogleCloudLoggingContracts2.MonitoredResourceDescriptors: HTTP.Interface {}

extension GoogleCloudLoggingContracts2.MonitoredResourceDescriptors.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/monitoredResourceDescriptors"
        HTTP.Query.form(GoogleCloudLoggingContracts2.MonitoredResourceDescriptors.Request.ListQuery.self)
    }
}

extension GoogleCloudLoggingContracts2.MonitoredResourceDescriptors {
    public enum Request {}
}

extension GoogleCloudLoggingContracts2.MonitoredResourceDescriptors.Request {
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
