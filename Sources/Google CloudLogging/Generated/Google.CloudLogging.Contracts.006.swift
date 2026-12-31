public import Google_CloudLogging_Types

extension Google.CloudLogging.Path {
    public struct Organizations: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
    }
}

extension Google.CloudLogging.Path {
    public var organizations: Google.CloudLogging.Path.Organizations { .init(contract: contract) }
}
