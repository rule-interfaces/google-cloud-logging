public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleCloudLoggingContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Projects: Projects.Interface, Sendable {
        public protocol Interface {
            var cmekSettings: GoogleCloudLoggingContracts2.Projects.CmekSettings { get }
            var settings: GoogleCloudLoggingContracts2.Projects.Settings { get }
            var exclusions: GoogleCloudLoggingContracts2.Projects.Exclusions { get }
            var locations: GoogleCloudLoggingContracts2.Projects.Locations { get }
            var logs: GoogleCloudLoggingContracts2.Projects.Logs { get }
            var metrics: GoogleCloudLoggingContracts2.Projects.Metrics { get }
            var sinks: GoogleCloudLoggingContracts2.Projects.Sinks { get }
        }
    }
}

extension GoogleCloudLoggingContracts2.Projects: HTTP.Interface {}
