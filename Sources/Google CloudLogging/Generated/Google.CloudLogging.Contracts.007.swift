public import Google_CloudLogging_Types

extension Google.CloudLogging.Path {
    public struct Projects: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
    }
}

extension Google.CloudLogging.Path {
    public var projects: Google.CloudLogging.Path.Projects { .init(contract: contract) }
}
