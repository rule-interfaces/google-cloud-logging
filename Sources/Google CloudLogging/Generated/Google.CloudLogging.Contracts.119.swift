public import Coder
public import Google_CloudLogging_Contracts_1
public import Google_Protocol_Buffers
public import IETF_RFC_3339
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
    public func get(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogBucket {
        try await self.contract.locations.buckets.get(
            parentType: self.parentType,
            parentId: self.parentId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            GoogleCloudLoggingContracts1.Locations.Buckets.Request.GetQuery(fields: fields)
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
        lifecycleState: GoogleCloudLoggingContracts1.Locations.Buckets.Request.Update.LifecycleState? = nil,
        locked: Bool? = nil,
        name: String? = nil,
        restrictedFields: [String]? = nil,
        retentionDays: Int32? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogBucket {
        try await self.contract.locations.buckets.update(
            parentType: self.parentType,
            parentId: self.parentId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            GoogleCloudLoggingContracts1.Locations.Buckets.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleCloudLoggingContracts1.Locations.Buckets.Request.Update(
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
        try await self.contract.locations.buckets.delete(parentType: self.parentType, parentId: self.parentId, locationId: self.locationId, bucketId: self.bucketId)
    }

    public func undelete(_ request: JSON) async throws(Google.CloudLogging.Failure) {
        try await self.contract.locations.buckets.undelete(parentType: self.parentType, parentId: self.parentId, locationId: self.locationId, bucketId: self.bucketId, request)
    }

    public func updateAsync(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        analyticsEnabled: Bool? = nil,
        cmekSettings: Google.CloudLogging.CmekSettings? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        indexConfigs: [Google.CloudLogging.IndexConfig]? = nil,
        lifecycleState: GoogleCloudLoggingContracts1.Locations.Buckets.Request.UpdateAsync.LifecycleState? = nil,
        locked: Bool? = nil,
        name: String? = nil,
        restrictedFields: [String]? = nil,
        retentionDays: Int32? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation {
        try await self.contract.locations.buckets.updateAsync(
            parentType: self.parentType,
            parentId: self.parentId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            GoogleCloudLoggingContracts1.Locations.Buckets.Request.UpdateAsyncQuery(updateMask: updateMask, fields: fields),
            GoogleCloudLoggingContracts1.Locations.Buckets.Request.UpdateAsync(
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
