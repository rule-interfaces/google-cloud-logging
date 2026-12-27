public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleCloudLoggingContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            var cmekSettings: GoogleCloudLoggingContracts2.Organizations.CmekSettings { get }
            var settings: GoogleCloudLoggingContracts2.Organizations.Settings { get }
            var exclusions: GoogleCloudLoggingContracts2.Organizations.Exclusions { get }
            var locations: GoogleCloudLoggingContracts2.Organizations.Locations { get }
            var logs: GoogleCloudLoggingContracts2.Organizations.Logs { get }
            var sinks: GoogleCloudLoggingContracts2.Organizations.Sinks { get }
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations: HTTP.Interface {}
