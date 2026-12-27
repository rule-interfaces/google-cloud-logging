public import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Parent.Location {
    public struct Buckets: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let parentType: String
        package let parentId: String
        package let locationId: String
    }
}

extension Google.CloudLogging.Path.Parent.Location {
    public var buckets: Google.CloudLogging.Path.Parent.Location.Buckets { .init(contract: contract, parentType: parentType, parentId: parentId, locationId: locationId) }
}

extension Google.CloudLogging.Path.Parent.Location.Buckets {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListBucketsResponse {
        try await self.contract.locations.buckets.list(
            parentType: self.parentType,
            parentId: self.parentId,
            locationId: self.locationId,
            GoogleCloudLoggingContracts1.Locations.Buckets.Request.ListQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleCloudLoggingContracts1.Locations.Buckets.Request.CreateQuery,
        _ request: GoogleCloudLoggingContracts1.Locations.Buckets.Request.Create
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogBucket {
        try await self.contract.locations.buckets.create(parentType: self.parentType, parentId: self.parentId, locationId: self.locationId, query, request)
    }

    public func createAsync(
        _ query: GoogleCloudLoggingContracts1.Locations.Buckets.Request.CreateAsyncQuery,
        _ request: GoogleCloudLoggingContracts1.Locations.Buckets.Request.CreateAsync
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation {
        try await self.contract.locations.buckets.createAsync(parentType: self.parentType, parentId: self.parentId, locationId: self.locationId, query, request)
    }
}
