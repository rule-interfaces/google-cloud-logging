public import Coder
public import Google_CloudLogging_Contracts_2
public import IETF_RFC_3339

extension Google.CloudLogging.Path.Organization.Location {
    public struct Buckets: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let organizationId: String
        package let locationId: String
    }
}

extension Google.CloudLogging.Path.Organization.Location {
    public var buckets: Google.CloudLogging.Path.Organization.Location.Buckets { .init(contract: contract, organizationId: organizationId, locationId: locationId) }
}

extension Google.CloudLogging.Path.Organization.Location.Buckets {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListBucketsResponse {
        try await self.contract.organizations.locations.buckets.list(
            organizationId: self.organizationId,
            locationId: self.locationId,
            GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        bucketId: String? = nil,
        fields: String? = nil,
        analyticsEnabled: Bool? = nil,
        cmekSettings: Google.CloudLogging.CmekSettings? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        indexConfigs: [Google.CloudLogging.IndexConfig]? = nil,
        lifecycleState: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.Create.LifecycleState? = nil,
        locked: Bool? = nil,
        name: String? = nil,
        restrictedFields: [String]? = nil,
        retentionDays: Int32? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogBucket {
        try await self.contract.organizations.locations.buckets.create(
            organizationId: self.organizationId,
            locationId: self.locationId,
            GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.CreateQuery(bucketId: bucketId, fields: fields),
            GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.Create(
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

    public func createAsync(
        bucketId: String? = nil,
        fields: String? = nil,
        analyticsEnabled: Bool? = nil,
        cmekSettings: Google.CloudLogging.CmekSettings? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        indexConfigs: [Google.CloudLogging.IndexConfig]? = nil,
        lifecycleState: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.CreateAsync.LifecycleState? = nil,
        locked: Bool? = nil,
        name: String? = nil,
        restrictedFields: [String]? = nil,
        retentionDays: Int32? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation {
        try await self.contract.organizations.locations.buckets.createAsync(
            organizationId: self.organizationId,
            locationId: self.locationId,
            GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.CreateAsyncQuery(bucketId: bucketId, fields: fields),
            GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.CreateAsync(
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
