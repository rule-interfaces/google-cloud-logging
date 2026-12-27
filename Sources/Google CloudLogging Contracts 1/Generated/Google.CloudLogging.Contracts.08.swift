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
public import JSON

extension GoogleCloudLoggingContracts1.BillingAccounts.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Operations: Operations.Interface, Sendable {
        public protocol Interface {
            func cancel(billingAccountId: String, locationId: String, operationId: String, _ request: JSON) async throws(Google.CloudLogging.Failure)
            func get(billingAccountId: String, locationId: String, operationId: String) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation
            func list(
                billingAccountId: String,
                locationId: String,
                _ query: GoogleCloudLoggingContracts1.BillingAccounts.Locations.Operations.Request.ListQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListOperationsResponse
        }
    }
}

extension GoogleCloudLoggingContracts1.BillingAccounts.Locations.Operations: HTTP.Interface {}

extension GoogleCloudLoggingContracts1.BillingAccounts.Locations.Operations.Cancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/billingAccounts"
        \.billingAccountId
        "locations"
        \.locationId
        "operations"
        HTTP.Segment.Value<String>(ending: ":cancel")
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleCloudLoggingContracts1.BillingAccounts.Locations.Operations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/billingAccounts"
        \.billingAccountId
        "locations"
        \.locationId
        "operations"
        \.operationId
    }
}

extension GoogleCloudLoggingContracts1.BillingAccounts.Locations.Operations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/billingAccounts"
        \.billingAccountId
        "locations"
        \.locationId
        "operations"
        HTTP.Query.form(GoogleCloudLoggingContracts1.BillingAccounts.Locations.Operations.Request.ListQuery.self)
    }
}

extension GoogleCloudLoggingContracts1.BillingAccounts.Locations.Operations {
    public enum Request {}
}

extension GoogleCloudLoggingContracts1.BillingAccounts.Locations.Operations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("returnPartialSuccess")
        public var returnPartialSuccess: Bool?

        public init(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, returnPartialSuccess: Bool? = nil) {
            self.filter = filter
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.returnPartialSuccess = returnPartialSuccess
        }
    }
}
