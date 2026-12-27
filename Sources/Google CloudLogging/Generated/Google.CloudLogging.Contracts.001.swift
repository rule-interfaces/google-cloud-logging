public import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Contracts_2
public import HTTP
public import HTTP_Router_Interface
public import Interface

extension GoogleCloudLoggingContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var billingAccounts: GoogleCloudLoggingContracts1.BillingAccounts { get }
            var entries: GoogleCloudLoggingContracts1.Entries { get }
            var exclusions: GoogleCloudLoggingContracts1.Exclusions { get }
            var folders: GoogleCloudLoggingContracts1.Folders { get }
            var locations: GoogleCloudLoggingContracts1.Locations { get }
            var logs: GoogleCloudLoggingContracts2.Logs { get }
            var monitoredResourceDescriptors: GoogleCloudLoggingContracts2.MonitoredResourceDescriptors { get }
            var organizations: GoogleCloudLoggingContracts2.Organizations { get }
            var projects: GoogleCloudLoggingContracts2.Projects { get }
            var sinks: GoogleCloudLoggingContracts2.Sinks { get }
            var cmekSettings: GoogleCloudLoggingContracts2.CmekSettings { get }
            var settings: GoogleCloudLoggingContracts2.Settings { get }
        }
    }
}

extension GoogleCloudLoggingContracts.API: HTTP.Interface {}

extension GoogleCloudLoggingContracts.API {
    public typealias BillingAccounts = GoogleCloudLoggingContracts1.BillingAccounts
}

extension GoogleCloudLoggingContracts.API {
    public typealias Entries = GoogleCloudLoggingContracts1.Entries
}

extension GoogleCloudLoggingContracts.API {
    public typealias Exclusions = GoogleCloudLoggingContracts1.Exclusions
}

extension GoogleCloudLoggingContracts.API {
    public typealias Folders = GoogleCloudLoggingContracts1.Folders
}

extension GoogleCloudLoggingContracts.API {
    public typealias Locations = GoogleCloudLoggingContracts1.Locations
}

extension GoogleCloudLoggingContracts.API {
    public typealias Logs = GoogleCloudLoggingContracts2.Logs
}

extension GoogleCloudLoggingContracts.API {
    public typealias MonitoredResourceDescriptors = GoogleCloudLoggingContracts2.MonitoredResourceDescriptors
}

extension GoogleCloudLoggingContracts.API {
    public typealias Organizations = GoogleCloudLoggingContracts2.Organizations
}

extension GoogleCloudLoggingContracts.API {
    public typealias Projects = GoogleCloudLoggingContracts2.Projects
}

extension GoogleCloudLoggingContracts.API {
    public typealias Sinks = GoogleCloudLoggingContracts2.Sinks
}

extension GoogleCloudLoggingContracts.API {
    public typealias CmekSettings = GoogleCloudLoggingContracts2.CmekSettings
}

extension GoogleCloudLoggingContracts.API {
    public typealias Settings = GoogleCloudLoggingContracts2.Settings
}
