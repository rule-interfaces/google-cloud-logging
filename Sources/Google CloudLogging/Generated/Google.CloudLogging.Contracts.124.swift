public import Coder
public import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types
public import Google_Protocol_Buffers

extension Google.CloudLogging.Path.Parent.Location.Bucket {
    public struct View: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let parentType: String
        package let parentId: String
        package let locationId: String
        package let bucketId: String
        package let viewId: String
    }
}

extension Google.CloudLogging.Path.Parent.Location.Bucket {
    public func view(_ viewId: String) -> Google.CloudLogging.Path.Parent.Location.Bucket.View {
        .init(contract: contract, parentType: parentType, parentId: parentId, locationId: locationId, bucketId: bucketId, viewId: viewId)
    }
}

extension Google.CloudLogging.Path.Parent.Location.Bucket.View {
    public func get() async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogView {
        try await self.contract.locations.buckets.views.get(parentType: self.parentType, parentId: self.parentId, locationId: self.locationId, bucketId: self.bucketId, viewId: self.viewId)
    }

    public func update(
        _ query: GoogleCloudLoggingContracts1.Locations.Buckets.Views.Request.UpdateQuery,
        _ request: GoogleCloudLoggingContracts1.Locations.Buckets.Views.Request.Update
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogView {
        try await self.contract.locations.buckets.views.update(
            parentType: self.parentType,
            parentId: self.parentId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            viewId: self.viewId,
            query,
            request
        )
    }

    public func delete() async throws(Google.CloudLogging.Failure) {
        try await self.contract.locations.buckets.views.delete(parentType: self.parentType, parentId: self.parentId, locationId: self.locationId, bucketId: self.bucketId, viewId: self.viewId)
    }

    public func getIamPolicy(options: Google.CloudLogging.GetPolicyOptions? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Policy {
        try await self.contract.locations.buckets.views.getIamPolicy(
            parentType: self.parentType,
            parentId: self.parentId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            viewId: self.viewId,
            GoogleCloudLoggingContracts1.Locations.Buckets.Views.Request.GetIamPolicy(options: options)
        )
    }

    public func setIamPolicy(
        policy: Google.CloudLogging.Policy,
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Policy {
        try await self.contract.locations.buckets.views.setIamPolicy(
            parentType: self.parentType,
            parentId: self.parentId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            viewId: self.viewId,
            GoogleCloudLoggingContracts1.Locations.Buckets.Views.Request.SetIamPolicy(policy: policy, updateMask: updateMask)
        )
    }

    public func testIamPermissions(permissions: [String]? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.TestIamPermissionsResponse {
        try await self.contract.locations.buckets.views.testIamPermissions(
            parentType: self.parentType,
            parentId: self.parentId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            viewId: self.viewId,
            GoogleCloudLoggingContracts1.Locations.Buckets.Views.Request.TestIamPermissions(permissions: permissions)
        )
    }
}
