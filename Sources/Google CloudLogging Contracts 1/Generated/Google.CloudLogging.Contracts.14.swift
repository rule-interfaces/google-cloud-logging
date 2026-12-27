public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleCloudLoggingContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct BillingAccounts: BillingAccounts.Interface, Sendable {
        public protocol Interface {
            var cmekSettings: GoogleCloudLoggingContracts1.BillingAccounts.CmekSettings { get }
            var settings: GoogleCloudLoggingContracts1.BillingAccounts.Settings { get }
            var exclusions: GoogleCloudLoggingContracts1.BillingAccounts.Exclusions { get }
            var locations: GoogleCloudLoggingContracts1.BillingAccounts.Locations { get }
            var logs: GoogleCloudLoggingContracts1.BillingAccounts.Logs { get }
            var sinks: GoogleCloudLoggingContracts1.BillingAccounts.Sinks { get }
        }
    }
}

extension GoogleCloudLoggingContracts1.BillingAccounts: HTTP.Interface {}
