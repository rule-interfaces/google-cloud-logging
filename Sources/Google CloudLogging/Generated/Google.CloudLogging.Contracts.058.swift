public import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Organization {
    public struct CmekSettings: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let organizationId: String
    }
}

extension Google.CloudLogging.Path.Organization {
    public var cmekSettings: Google.CloudLogging.Path.Organization.CmekSettings { .init(contract: contract, organizationId: organizationId) }
}

extension Google.CloudLogging.Path.Organization.CmekSettings {
    public func get() async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.CmekSettings { try await self.contract.organizations.cmekSettings.get(organizationId: self.organizationId) }

    public func update(
        _ query: GoogleCloudLoggingContracts2.Organizations.CmekSettings.Request.UpdateQuery,
        _ request: GoogleCloudLoggingContracts2.Organizations.CmekSettings.Request.Update
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.CmekSettings {
        try await self.contract.organizations.cmekSettings.update(organizationId: self.organizationId, query, request)
    }
}
