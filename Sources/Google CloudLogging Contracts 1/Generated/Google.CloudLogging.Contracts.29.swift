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

extension GoogleCloudLoggingContracts1.Folders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            func delete(folderId: String, logId: String) async throws(Google.CloudLogging.Failure)
            func list(folderId: String, _ query: GoogleCloudLoggingContracts1.Folders.Logs.Request.ListQuery) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListLogsResponse
        }
    }
}

extension GoogleCloudLoggingContracts1.Folders.Logs: HTTP.Interface {}

extension GoogleCloudLoggingContracts1.Folders.Logs.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/folders"
        \.folderId
        "logs"
        \.logId
    }
}

extension GoogleCloudLoggingContracts1.Folders.Logs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/folders"
        \.folderId
        "logs"
        HTTP.Query.form(GoogleCloudLoggingContracts1.Folders.Logs.Request.ListQuery.self)
    }
}

extension GoogleCloudLoggingContracts1.Folders.Logs {
    public enum Request {}
}

extension GoogleCloudLoggingContracts1.Folders.Logs.Request {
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
