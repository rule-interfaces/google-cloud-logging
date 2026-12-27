public import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Organization {
    public struct Settings: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let organizationId: String
    }
}

extension Google.CloudLogging.Path.Organization {
    public var settings: Google.CloudLogging.Path.Organization.Settings { .init(contract: contract, organizationId: organizationId) }
}

extension Google.CloudLogging.Path.Organization.Settings {
    public func get() async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Settings { try await self.contract.organizations.settings.get(organizationId: self.organizationId) }

    public func update(
        _ query: GoogleCloudLoggingContracts2.Organizations.Settings.Request.UpdateQuery,
        _ request: GoogleCloudLoggingContracts2.Organizations.Settings.Request.Update
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Settings {
        try await self.contract.organizations.settings.update(organizationId: self.organizationId, query, request)
    }
}
