import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Organization.Location {
    public struct RecentQueries: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let organizationId: String
        package let locationId: String
    }
}

extension Google.CloudLogging.Path.Organization.Location {
    public var recentQueries: Google.CloudLogging.Path.Organization.Location.RecentQueries { .init(contract: contract, organizationId: organizationId, locationId: locationId) }
}

extension Google.CloudLogging.Path.Organization.Location.RecentQueries {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListRecentQueriesResponse {
        try await self.contract.organizations.locations.recentQueries.list(
            organizationId: self.organizationId,
            locationId: self.locationId,
            GoogleCloudLoggingContracts2.Organizations.Locations.RecentQueries.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }
}
