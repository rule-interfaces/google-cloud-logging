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
    public struct Locations: Locations.Interface, Sendable {
        public protocol Interface {
            var buckets: GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets { get }
            var operations: GoogleCloudLoggingContracts1.BillingAccounts.Locations.Operations { get }
            var recentQueries: GoogleCloudLoggingContracts1.BillingAccounts.Locations.RecentQueries { get }
            var savedQueries: GoogleCloudLoggingContracts1.BillingAccounts.Locations.SavedQueries { get }
            func get(billingAccountId: String, locationId: String) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Location
            func list(
                billingAccountId: String,
                _ query: GoogleCloudLoggingContracts1.BillingAccounts.Locations.Request.ListQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListLocationsResponse
        }
    }
}

extension GoogleCloudLoggingContracts1.BillingAccounts.Locations: HTTP.Interface {}

extension GoogleCloudLoggingContracts1.BillingAccounts.Locations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/billingAccounts"
        \.billingAccountId
        "locations"
        \.locationId
    }
}

extension GoogleCloudLoggingContracts1.BillingAccounts.Locations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/billingAccounts"
        \.billingAccountId
        "locations"
        HTTP.Query.form(GoogleCloudLoggingContracts1.BillingAccounts.Locations.Request.ListQuery.self)
    }
}

extension GoogleCloudLoggingContracts1.BillingAccounts.Locations {
    public enum Request {}
}

extension GoogleCloudLoggingContracts1.BillingAccounts.Locations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("extraLocationTypes")
        public var extraLocationTypes: [String]?
        public var filter: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?

        public init(extraLocationTypes: [String]? = nil, filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil) {
            self.extraLocationTypes = extraLocationTypes
            self.filter = filter
            self.pageSize = pageSize
            self.pageToken = pageToken
        }
    }
}
