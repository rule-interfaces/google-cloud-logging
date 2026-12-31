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

extension GoogleCloudLoggingContracts1.BillingAccounts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            func delete(billingAccountId: String, logId: String) async throws(Google.CloudLogging.Failure)
            func list(
                billingAccountId: String,
                _ query: GoogleCloudLoggingContracts1.BillingAccounts.Logs.Request.ListQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListLogsResponse
        }
    }
}

extension GoogleCloudLoggingContracts1.BillingAccounts.Logs: HTTP.Interface {}

extension GoogleCloudLoggingContracts1.BillingAccounts.Logs.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/billingAccounts"
        \.billingAccountId
        "logs"
        \.logId
    }
}

extension GoogleCloudLoggingContracts1.BillingAccounts.Logs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/billingAccounts"
        \.billingAccountId
        "logs"
        HTTP.Query.form(GoogleCloudLoggingContracts1.BillingAccounts.Logs.Request.ListQuery.self)
    }
}

extension GoogleCloudLoggingContracts1.BillingAccounts.Logs {
    public enum Request {}
}

extension GoogleCloudLoggingContracts1.BillingAccounts.Logs.Request {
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
