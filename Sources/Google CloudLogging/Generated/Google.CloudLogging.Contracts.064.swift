public import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Organization {
    public struct Exclusion: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let organizationId: String
        package let exclusionId: String
    }
}

extension Google.CloudLogging.Path.Organization {
    public func exclusion(_ exclusionId: String) -> Google.CloudLogging.Path.Organization.Exclusion { .init(contract: contract, organizationId: organizationId, exclusionId: exclusionId) }
}

extension Google.CloudLogging.Path.Organization.Exclusion {
    public func get() async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogExclusion {
        try await self.contract.organizations.exclusions.get(organizationId: self.organizationId, exclusionId: self.exclusionId)
    }

    public func update(
        _ query: GoogleCloudLoggingContracts2.Organizations.Exclusions.Request.UpdateQuery,
        _ request: GoogleCloudLoggingContracts2.Organizations.Exclusions.Request.Update
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogExclusion {
        try await self.contract.organizations.exclusions.update(organizationId: self.organizationId, exclusionId: self.exclusionId, query, request)
    }

    public func delete() async throws(Google.CloudLogging.Failure) { try await self.contract.organizations.exclusions.delete(organizationId: self.organizationId, exclusionId: self.exclusionId) }
}
