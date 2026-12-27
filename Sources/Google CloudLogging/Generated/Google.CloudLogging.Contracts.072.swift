public import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Organization.Location.Bucket {
    public struct Links: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let organizationId: String
        package let locationId: String
        package let bucketId: String
    }
}

extension Google.CloudLogging.Path.Organization.Location.Bucket {
    public var links: Google.CloudLogging.Path.Organization.Location.Bucket.Links { .init(contract: contract, organizationId: organizationId, locationId: locationId, bucketId: bucketId) }
}

extension Google.CloudLogging.Path.Organization.Location.Bucket.Links {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListLinksResponse {
        try await self.contract.organizations.locations.buckets.links.list(
            organizationId: self.organizationId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Links.Request.ListQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Links.Request.CreateQuery,
        _ request: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Links.Request.Create
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation {
        try await self.contract.organizations.locations.buckets.links.create(organizationId: self.organizationId, locationId: self.locationId, bucketId: self.bucketId, query, request)
    }
}
