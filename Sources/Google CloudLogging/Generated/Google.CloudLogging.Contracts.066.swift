public import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Organization.Location {
    public struct Buckets: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let organizationId: String
        package let locationId: String
    }
}

extension Google.CloudLogging.Path.Organization.Location {
    public var buckets: Google.CloudLogging.Path.Organization.Location.Buckets { .init(contract: contract, organizationId: organizationId, locationId: locationId) }
}

extension Google.CloudLogging.Path.Organization.Location.Buckets {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListBucketsResponse {
        try await self.contract.organizations.locations.buckets.list(
            organizationId: self.organizationId,
            locationId: self.locationId,
            GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.ListQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.CreateQuery,
        _ request: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.Create
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogBucket {
        try await self.contract.organizations.locations.buckets.create(organizationId: self.organizationId, locationId: self.locationId, query, request)
    }

    public func createAsync(
        _ query: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.CreateAsyncQuery,
        _ request: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.CreateAsync
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation {
        try await self.contract.organizations.locations.buckets.createAsync(organizationId: self.organizationId, locationId: self.locationId, query, request)
    }
}
