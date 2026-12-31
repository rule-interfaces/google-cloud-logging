import Coder_Macros
public import Form
public import Form_Macros
public import Google_CloudLogging_Types
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GoogleCloudLoggingContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            func delete(parentType: String, parentId: String, logId: String) async throws(Google.CloudLogging.Failure)
            func list(
                parentType: String,
                parentId: String,
                _ query: GoogleCloudLoggingContracts2.Logs.Request.ListQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListLogsResponse
        }
    }
}

extension GoogleCloudLoggingContracts2.Logs: HTTP.Interface {}

extension GoogleCloudLoggingContracts2.Logs.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except("v2/billingAccounts/{}/logs/{}", "v2/folders/{}/logs/{}", "v2/organizations/{}/logs/{}", "v2/projects/{}/logs/{}")
        "v2"
        \.parentType
        \.parentId
        "logs"
        \.logId
    }
}

extension GoogleCloudLoggingContracts2.Logs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("v2/billingAccounts/{}/logs", "v2/folders/{}/logs", "v2/organizations/{}/logs", "v2/projects/{}/logs")
        "v2"
        \.parentType
        \.parentId
        "logs"
        HTTP.Query.form(GoogleCloudLoggingContracts2.Logs.Request.ListQuery.self)
    }
}

extension GoogleCloudLoggingContracts2.Logs {
    public enum Request {}
}

extension GoogleCloudLoggingContracts2.Logs.Request {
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
