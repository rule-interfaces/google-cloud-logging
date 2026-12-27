public import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types
public import JSON

extension Google.CloudLogging.Path.Folder.Location {
    public struct Bucket: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let folderId: String
        package let locationId: String
        package let bucketId: String
    }
}

extension Google.CloudLogging.Path.Folder.Location {
    public func bucket(_ bucketId: String) -> Google.CloudLogging.Path.Folder.Location.Bucket { .init(contract: contract, folderId: folderId, locationId: locationId, bucketId: bucketId) }
}

extension Google.CloudLogging.Path.Folder.Location.Bucket {
    public func get() async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogBucket {
        try await self.contract.folders.locations.buckets.get(folderId: self.folderId, locationId: self.locationId, bucketId: self.bucketId)
    }

    public func update(
        _ query: GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Request.UpdateQuery,
        _ request: GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Request.Update
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogBucket {
        try await self.contract.folders.locations.buckets.update(folderId: self.folderId, locationId: self.locationId, bucketId: self.bucketId, query, request)
    }

    public func delete() async throws(Google.CloudLogging.Failure) {
        try await self.contract.folders.locations.buckets.delete(folderId: self.folderId, locationId: self.locationId, bucketId: self.bucketId)
    }

    public func undelete(_ request: JSON) async throws(Google.CloudLogging.Failure) {
        try await self.contract.folders.locations.buckets.undelete(folderId: self.folderId, locationId: self.locationId, bucketId: self.bucketId, request)
    }

    public func updateAsync(
        _ query: GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Request.UpdateAsyncQuery,
        _ request: GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Request.UpdateAsync
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation {
        try await self.contract.folders.locations.buckets.updateAsync(folderId: self.folderId, locationId: self.locationId, bucketId: self.bucketId, query, request)
    }
}
