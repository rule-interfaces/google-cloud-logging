public import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types
public import JSON

extension Google.CloudLogging.Path.Project.Location {
    public struct Bucket: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let projectId: String
        package let locationId: String
        package let bucketId: String
    }
}

extension Google.CloudLogging.Path.Project.Location {
    public func bucket(_ bucketId: String) -> Google.CloudLogging.Path.Project.Location.Bucket { .init(contract: contract, projectId: projectId, locationId: locationId, bucketId: bucketId) }
}

extension Google.CloudLogging.Path.Project.Location.Bucket {
    public func get() async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogBucket {
        try await self.contract.projects.locations.buckets.get(projectId: self.projectId, locationId: self.locationId, bucketId: self.bucketId)
    }

    public func update(
        _ query: GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Request.UpdateQuery,
        _ request: GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Request.Update
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogBucket {
        try await self.contract.projects.locations.buckets.update(projectId: self.projectId, locationId: self.locationId, bucketId: self.bucketId, query, request)
    }

    public func delete() async throws(Google.CloudLogging.Failure) {
        try await self.contract.projects.locations.buckets.delete(projectId: self.projectId, locationId: self.locationId, bucketId: self.bucketId)
    }

    public func undelete(_ request: JSON) async throws(Google.CloudLogging.Failure) {
        try await self.contract.projects.locations.buckets.undelete(projectId: self.projectId, locationId: self.locationId, bucketId: self.bucketId, request)
    }

    public func updateAsync(
        _ query: GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Request.UpdateAsyncQuery,
        _ request: GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Request.UpdateAsync
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation {
        try await self.contract.projects.locations.buckets.updateAsync(projectId: self.projectId, locationId: self.locationId, bucketId: self.bucketId, query, request)
    }
}
