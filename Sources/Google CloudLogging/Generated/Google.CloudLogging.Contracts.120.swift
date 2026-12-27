public import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types
public import JSON

extension Google.CloudLogging.Path.Parent.Location {
    public struct Bucket: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let parentType: String
        package let parentId: String
        package let locationId: String
        package let bucketId: String
    }
}

extension Google.CloudLogging.Path.Parent.Location {
    public func bucket(_ bucketId: String) -> Google.CloudLogging.Path.Parent.Location.Bucket {
        .init(contract: contract, parentType: parentType, parentId: parentId, locationId: locationId, bucketId: bucketId)
    }
}

extension Google.CloudLogging.Path.Parent.Location.Bucket {
    public func get() async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogBucket {
        try await self.contract.locations.buckets.get(parentType: self.parentType, parentId: self.parentId, locationId: self.locationId, bucketId: self.bucketId)
    }

    public func update(
        _ query: GoogleCloudLoggingContracts1.Locations.Buckets.Request.UpdateQuery,
        _ request: GoogleCloudLoggingContracts1.Locations.Buckets.Request.Update
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogBucket {
        try await self.contract.locations.buckets.update(parentType: self.parentType, parentId: self.parentId, locationId: self.locationId, bucketId: self.bucketId, query, request)
    }

    public func delete() async throws(Google.CloudLogging.Failure) {
        try await self.contract.locations.buckets.delete(parentType: self.parentType, parentId: self.parentId, locationId: self.locationId, bucketId: self.bucketId)
    }

    public func undelete(_ request: JSON) async throws(Google.CloudLogging.Failure) {
        try await self.contract.locations.buckets.undelete(parentType: self.parentType, parentId: self.parentId, locationId: self.locationId, bucketId: self.bucketId, request)
    }

    public func updateAsync(
        _ query: GoogleCloudLoggingContracts1.Locations.Buckets.Request.UpdateAsyncQuery,
        _ request: GoogleCloudLoggingContracts1.Locations.Buckets.Request.UpdateAsync
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation {
        try await self.contract.locations.buckets.updateAsync(parentType: self.parentType, parentId: self.parentId, locationId: self.locationId, bucketId: self.bucketId, query, request)
    }
}
