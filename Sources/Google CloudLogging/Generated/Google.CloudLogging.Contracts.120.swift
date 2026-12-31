public import Coder
public import Google_CloudLogging_Contracts_1
public import IETF_RFC_3339

extension Google.CloudLogging.Path.Parent.Location.Bucket {
    public struct Links: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let parentType: String
        package let parentId: String
        package let locationId: String
        package let bucketId: String
    }
}

extension Google.CloudLogging.Path.Parent.Location.Bucket {
    public var links: Google.CloudLogging.Path.Parent.Location.Bucket.Links { .init(contract: contract, parentType: parentType, parentId: parentId, locationId: locationId, bucketId: bucketId) }
}

extension Google.CloudLogging.Path.Parent.Location.Bucket.Links {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListLinksResponse {
        try await self.contract.locations.buckets.links.list(
            parentType: self.parentType,
            parentId: self.parentId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            GoogleCloudLoggingContracts1.Locations.Buckets.Links.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        linkId: String? = nil,
        fields: String? = nil,
        bigqueryDataset: Google.CloudLogging.BigQueryDataset? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        lifecycleState: GoogleCloudLoggingContracts1.Locations.Buckets.Links.Request.Create.LifecycleState? = nil,
        name: String? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation {
        try await self.contract.locations.buckets.links.create(
            parentType: self.parentType,
            parentId: self.parentId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            GoogleCloudLoggingContracts1.Locations.Buckets.Links.Request.CreateQuery(linkId: linkId, fields: fields),
            GoogleCloudLoggingContracts1.Locations.Buckets.Links.Request.Create(
                bigqueryDataset: bigqueryDataset,
                createTime: createTime,
                description: description,
                lifecycleState: lifecycleState,
                name: name
            )
        )
    }
}
