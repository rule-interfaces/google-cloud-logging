public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleCloudLoggingContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Folders: Folders.Interface, Sendable {
        public protocol Interface {
            var cmekSettings: GoogleCloudLoggingContracts1.Folders.CmekSettings { get }
            var settings: GoogleCloudLoggingContracts1.Folders.Settings { get }
            var exclusions: GoogleCloudLoggingContracts1.Folders.Exclusions { get }
            var locations: GoogleCloudLoggingContracts1.Folders.Locations { get }
            var logs: GoogleCloudLoggingContracts1.Folders.Logs { get }
            var sinks: GoogleCloudLoggingContracts1.Folders.Sinks { get }
        }
    }
}

extension GoogleCloudLoggingContracts1.Folders: HTTP.Interface {}
