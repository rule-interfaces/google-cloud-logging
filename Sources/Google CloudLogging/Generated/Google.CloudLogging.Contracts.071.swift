public import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types
public import JSON

extension Google.CloudLogging.Path.Organization.Location {
    public struct Bucket: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let organizationId: String
        package let locationId: String
        package let bucketId: String
    }
}

extension Google.CloudLogging.Path.Organization.Location {
    public func bucket(_ bucketId: String) -> Google.CloudLogging.Path.Organization.Location.Bucket {
        .init(contract: contract, organizationId: organizationId, locationId: locationId, bucketId: bucketId)
    }
}

extension Google.CloudLogging.Path.Organization.Location.Bucket {
    public func get() async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogBucket {
        try await self.contract.organizations.locations.buckets.get(organizationId: self.organizationId, locationId: self.locationId, bucketId: self.bucketId)
    }

    public func update(
        _ query: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.UpdateQuery,
        _ request: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.Update
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogBucket {
        try await self.contract.organizations.locations.buckets.update(organizationId: self.organizationId, locationId: self.locationId, bucketId: self.bucketId, query, request)
    }

    public func delete() async throws(Google.CloudLogging.Failure) {
        try await self.contract.organizations.locations.buckets.delete(organizationId: self.organizationId, locationId: self.locationId, bucketId: self.bucketId)
    }

    public func undelete(_ request: JSON) async throws(Google.CloudLogging.Failure) {
        try await self.contract.organizations.locations.buckets.undelete(organizationId: self.organizationId, locationId: self.locationId, bucketId: self.bucketId, request)
    }

    public func updateAsync(
        _ query: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.UpdateAsyncQuery,
        _ request: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.UpdateAsync
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation {
        try await self.contract.organizations.locations.buckets.updateAsync(organizationId: self.organizationId, locationId: self.locationId, bucketId: self.bucketId, query, request)
    }
}
