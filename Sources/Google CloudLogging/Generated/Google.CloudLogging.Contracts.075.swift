public import Coder
public import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types
public import Google_Protocol_Buffers

extension Google.CloudLogging.Path.Organization.Location.Bucket {
    public struct View: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let organizationId: String
        package let locationId: String
        package let bucketId: String
        package let viewId: String
    }
}

extension Google.CloudLogging.Path.Organization.Location.Bucket {
    public func view(_ viewId: String) -> Google.CloudLogging.Path.Organization.Location.Bucket.View {
        .init(contract: contract, organizationId: organizationId, locationId: locationId, bucketId: bucketId, viewId: viewId)
    }
}

extension Google.CloudLogging.Path.Organization.Location.Bucket.View {
    public func get() async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogView {
        try await self.contract.organizations.locations.buckets.views.get(organizationId: self.organizationId, locationId: self.locationId, bucketId: self.bucketId, viewId: self.viewId)
    }

    public func update(
        _ query: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.UpdateQuery,
        _ request: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.Update
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogView {
        try await self.contract.organizations.locations.buckets.views.update(
            organizationId: self.organizationId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            viewId: self.viewId,
            query,
            request
        )
    }

    public func delete() async throws(Google.CloudLogging.Failure) {
        try await self.contract.organizations.locations.buckets.views.delete(organizationId: self.organizationId, locationId: self.locationId, bucketId: self.bucketId, viewId: self.viewId)
    }

    public func getIamPolicy(options: Google.CloudLogging.GetPolicyOptions? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Policy {
        try await self.contract.organizations.locations.buckets.views.getIamPolicy(
            organizationId: self.organizationId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            viewId: self.viewId,
            GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.GetIamPolicy(options: options)
        )
    }

    public func setIamPolicy(
        policy: Google.CloudLogging.Policy,
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Policy {
        try await self.contract.organizations.locations.buckets.views.setIamPolicy(
            organizationId: self.organizationId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            viewId: self.viewId,
            GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.SetIamPolicy(policy: policy, updateMask: updateMask)
        )
    }

    public func testIamPermissions(permissions: [String]? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.TestIamPermissionsResponse {
        try await self.contract.organizations.locations.buckets.views.testIamPermissions(
            organizationId: self.organizationId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            viewId: self.viewId,
            GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.TestIamPermissions(permissions: permissions)
        )
    }
}
