public import Coder
public import Google_CloudLogging_Contracts_2
public import Google_Protocol_Buffers
public import IETF_RFC_3339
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
    public func get(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogBucket {
        try await self.contract.organizations.locations.buckets.get(
            organizationId: self.organizationId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        analyticsEnabled: Bool? = nil,
        cmekSettings: Google.CloudLogging.CmekSettings? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        indexConfigs: [Google.CloudLogging.IndexConfig]? = nil,
        lifecycleState: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.Update.LifecycleState? = nil,
        locked: Bool? = nil,
        name: String? = nil,
        restrictedFields: [String]? = nil,
        retentionDays: Int32? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogBucket {
        try await self.contract.organizations.locations.buckets.update(
            organizationId: self.organizationId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.Update(
                analyticsEnabled: analyticsEnabled,
                cmekSettings: cmekSettings,
                createTime: createTime,
                description: description,
                indexConfigs: indexConfigs,
                lifecycleState: lifecycleState,
                locked: locked,
                name: name,
                restrictedFields: restrictedFields,
                retentionDays: retentionDays,
                updateTime: updateTime
            )
        )
    }

    public func delete() async throws(Google.CloudLogging.Failure) {
        try await self.contract.organizations.locations.buckets.delete(organizationId: self.organizationId, locationId: self.locationId, bucketId: self.bucketId)
    }

    public func undelete(_ request: JSON) async throws(Google.CloudLogging.Failure) {
        try await self.contract.organizations.locations.buckets.undelete(organizationId: self.organizationId, locationId: self.locationId, bucketId: self.bucketId, request)
    }

    public func updateAsync(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        analyticsEnabled: Bool? = nil,
        cmekSettings: Google.CloudLogging.CmekSettings? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        indexConfigs: [Google.CloudLogging.IndexConfig]? = nil,
        lifecycleState: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.UpdateAsync.LifecycleState? = nil,
        locked: Bool? = nil,
        name: String? = nil,
        restrictedFields: [String]? = nil,
        retentionDays: Int32? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation {
        try await self.contract.organizations.locations.buckets.updateAsync(
            organizationId: self.organizationId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.UpdateAsyncQuery(updateMask: updateMask, fields: fields),
            GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.UpdateAsync(
                analyticsEnabled: analyticsEnabled,
                cmekSettings: cmekSettings,
                createTime: createTime,
                description: description,
                indexConfigs: indexConfigs,
                lifecycleState: lifecycleState,
                locked: locked,
                name: name,
                restrictedFields: restrictedFields,
                retentionDays: retentionDays,
                updateTime: updateTime
            )
        )
    }
}
