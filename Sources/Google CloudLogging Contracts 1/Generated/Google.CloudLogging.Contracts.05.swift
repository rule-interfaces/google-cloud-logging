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

extension GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Logs: Logs.Interface, Sendable {
        public protocol Interface {
            func list(
                billingAccountId: String,
                locationId: String,
                bucketId: String,
                viewId: String,
                _ query: GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Logs.Request.ListQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListLogsResponse
        }
    }
}

extension GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Logs: HTTP.Interface {}

extension GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Logs.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/billingAccounts"
        \.billingAccountId
        "locations"
        \.locationId
        "buckets"
        \.bucketId
        "views"
        \.viewId
        "logs"
        HTTP.Query.form(GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Logs.Request.ListQuery.self)
    }
}

extension GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Logs {
    public enum Request {}
}

extension GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Logs.Request {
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
