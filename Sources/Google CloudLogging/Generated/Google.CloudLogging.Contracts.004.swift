public import Google_CloudLogging_Types

extension Google.CloudLogging.Path {
    public struct Folders: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
    }
}

extension Google.CloudLogging.Path {
    public var folders: Google.CloudLogging.Path.Folders { .init(contract: contract) }
}
