public import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Organization.Location {
    public struct SavedQuery: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let organizationId: String
        package let locationId: String
        package let savedQueryId: String
    }
}

extension Google.CloudLogging.Path.Organization.Location {
    public func savedQuery(_ savedQueryId: String) -> Google.CloudLogging.Path.Organization.Location.SavedQuery {
        .init(contract: contract, organizationId: organizationId, locationId: locationId, savedQueryId: savedQueryId)
    }
}

extension Google.CloudLogging.Path.Organization.Location.SavedQuery {
    public func get() async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.SavedQuery {
        try await self.contract.organizations.locations.savedQueries.get(organizationId: self.organizationId, locationId: self.locationId, savedQueryId: self.savedQueryId)
    }

    public func update(
        _ query: GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request.UpdateQuery,
        _ request: GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request.Update
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.SavedQuery {
        try await self.contract.organizations.locations.savedQueries.update(organizationId: self.organizationId, locationId: self.locationId, savedQueryId: self.savedQueryId, query, request)
    }

    public func delete() async throws(Google.CloudLogging.Failure) {
        try await self.contract.organizations.locations.savedQueries.delete(organizationId: self.organizationId, locationId: self.locationId, savedQueryId: self.savedQueryId)
    }
}
