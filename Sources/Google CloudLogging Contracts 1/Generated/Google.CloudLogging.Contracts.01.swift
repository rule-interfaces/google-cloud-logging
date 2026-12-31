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
    public struct CmekSettings: CmekSettings.Interface, Sendable {
        public protocol Interface {
            func get(
                billingAccountId: String,
                _ query: GoogleCloudLoggingContracts1.BillingAccounts.CmekSettings.Request.GetQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.CmekSettings
        }
    }
}

extension GoogleCloudLoggingContracts1.BillingAccounts.CmekSettings: HTTP.Interface {}

extension GoogleCloudLoggingContracts1.BillingAccounts.CmekSettings.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/billingAccounts"
        \.billingAccountId
        "cmekSettings"
        HTTP.Query.form(GoogleCloudLoggingContracts1.BillingAccounts.CmekSettings.Request.GetQuery.self)
    }
}

extension GoogleCloudLoggingContracts1.BillingAccounts.CmekSettings {
    public enum Request {}
}

extension GoogleCloudLoggingContracts1.BillingAccounts.CmekSettings.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}
