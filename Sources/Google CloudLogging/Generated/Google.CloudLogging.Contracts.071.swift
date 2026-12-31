public import Coder
public import Google_CloudLogging_Contracts_2
public import IETF_RFC_3339

extension Google.CloudLogging.Path.Organization.Location.Bucket {
    public struct Links: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let organizationId: String
        package let locationId: String
        package let bucketId: String
    }
}

extension Google.CloudLogging.Path.Organization.Location.Bucket {
    public var links: Google.CloudLogging.Path.Organization.Location.Bucket.Links { .init(contract: contract, organizationId: organizationId, locationId: locationId, bucketId: bucketId) }
}

extension Google.CloudLogging.Path.Organization.Location.Bucket.Links {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListLinksResponse {
        try await self.contract.organizations.locations.buckets.links.list(
            organizationId: self.organizationId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Links.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        linkId: String? = nil,
        fields: String? = nil,
        bigqueryDataset: Google.CloudLogging.BigQueryDataset? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        lifecycleState: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Links.Request.Create.LifecycleState? = nil,
        name: String? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation {
        try await self.contract.organizations.locations.buckets.links.create(
            organizationId: self.organizationId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Links.Request.CreateQuery(linkId: linkId, fields: fields),
            GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Links.Request.Create(
                bigqueryDataset: bigqueryDataset,
                createTime: createTime,
                description: description,
                lifecycleState: lifecycleState,
                name: name
            )
        )
    }
}
