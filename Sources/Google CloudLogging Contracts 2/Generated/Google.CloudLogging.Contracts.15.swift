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

extension GoogleCloudLoggingContracts2.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            func delete(organizationId: String, logId: String) async throws(Google.CloudLogging.Failure)
            func list(
                organizationId: String,
                _ query: GoogleCloudLoggingContracts2.Organizations.Logs.Request.ListQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListLogsResponse
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Logs: HTTP.Interface {}

extension GoogleCloudLoggingContracts2.Organizations.Logs.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/organizations"
        \.organizationId
        "logs"
        \.logId
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Logs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/organizations"
        \.organizationId
        "logs"
        HTTP.Query.form(GoogleCloudLoggingContracts2.Organizations.Logs.Request.ListQuery.self)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Logs {
    public enum Request {}
}

extension GoogleCloudLoggingContracts2.Organizations.Logs.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("resourceNames")
        public var resourceNames: [String]?
        public var fields: String?

        public init(pageSize: Int32? = nil, pageToken: String? = nil, resourceNames: [String]? = nil, fields: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.resourceNames = resourceNames
            self.fields = fields
        }
    }
}
