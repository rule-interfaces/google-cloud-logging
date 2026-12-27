public import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Organization.Location {
    public struct LogScopes: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let organizationId: String
        package let locationId: String
    }
}

extension Google.CloudLogging.Path.Organization.Location {
    public var logScopes: Google.CloudLogging.Path.Organization.Location.LogScopes { .init(contract: contract, organizationId: organizationId, locationId: locationId) }
}

extension Google.CloudLogging.Path.Organization.Location.LogScopes {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListLogScopesResponse {
        try await self.contract.organizations.locations.logScopes.list(
            organizationId: self.organizationId,
            locationId: self.locationId,
            GoogleCloudLoggingContracts2.Organizations.Locations.LogScopes.Request.ListQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleCloudLoggingContracts2.Organizations.Locations.LogScopes.Request.CreateQuery,
        _ request: GoogleCloudLoggingContracts2.Organizations.Locations.LogScopes.Request.Create
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogScope {
        try await self.contract.organizations.locations.logScopes.create(organizationId: self.organizationId, locationId: self.locationId, query, request)
    }
}
