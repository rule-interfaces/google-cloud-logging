public import Google_CloudLogging_Types

extension Google.CloudLogging.Path {
    public struct Organization: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let organizationId: String
    }
}

extension Google.CloudLogging.Path {
    public func organization(_ organizationId: String) -> Google.CloudLogging.Path.Organization { .init(contract: contract, organizationId: organizationId) }
}
