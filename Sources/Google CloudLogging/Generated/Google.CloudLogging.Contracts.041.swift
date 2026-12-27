public import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Folder.Location {
    public struct Buckets: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let folderId: String
        package let locationId: String
    }
}

extension Google.CloudLogging.Path.Folder.Location {
    public var buckets: Google.CloudLogging.Path.Folder.Location.Buckets { .init(contract: contract, folderId: folderId, locationId: locationId) }
}

extension Google.CloudLogging.Path.Folder.Location.Buckets {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListBucketsResponse {
        try await self.contract.folders.locations.buckets.list(
            folderId: self.folderId,
            locationId: self.locationId,
            GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Request.ListQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Request.CreateQuery,
        _ request: GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Request.Create
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogBucket {
        try await self.contract.folders.locations.buckets.create(folderId: self.folderId, locationId: self.locationId, query, request)
    }

    public func createAsync(
        _ query: GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Request.CreateAsyncQuery,
        _ request: GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Request.CreateAsync
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation {
        try await self.contract.folders.locations.buckets.createAsync(folderId: self.folderId, locationId: self.locationId, query, request)
    }
}
