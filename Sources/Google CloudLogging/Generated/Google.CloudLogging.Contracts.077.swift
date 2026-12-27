public import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Organization.Location {
    public struct LogScope: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let organizationId: String
        package let locationId: String
        package let logScopeId: String
    }
}

extension Google.CloudLogging.Path.Organization.Location {
    public func logScope(_ logScopeId: String) -> Google.CloudLogging.Path.Organization.Location.LogScope {
        .init(contract: contract, organizationId: organizationId, locationId: locationId, logScopeId: logScopeId)
    }
}

extension Google.CloudLogging.Path.Organization.Location.LogScope {
    public func get() async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogScope {
        try await self.contract.organizations.locations.logScopes.get(organizationId: self.organizationId, locationId: self.locationId, logScopeId: self.logScopeId)
    }

    public func update(
        _ query: GoogleCloudLoggingContracts2.Organizations.Locations.LogScopes.Request.UpdateQuery,
        _ request: GoogleCloudLoggingContracts2.Organizations.Locations.LogScopes.Request.Update
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogScope {
        try await self.contract.organizations.locations.logScopes.update(organizationId: self.organizationId, locationId: self.locationId, logScopeId: self.logScopeId, query, request)
    }

    public func delete() async throws(Google.CloudLogging.Failure) {
        try await self.contract.organizations.locations.logScopes.delete(organizationId: self.organizationId, locationId: self.locationId, logScopeId: self.logScopeId)
    }
}
