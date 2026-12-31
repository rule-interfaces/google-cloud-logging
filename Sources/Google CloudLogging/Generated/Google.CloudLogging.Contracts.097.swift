public import Coder
public import Google_CloudLogging_Contracts_2
public import IETF_RFC_3339

extension Google.CloudLogging.Path.Project.Location.Bucket {
    public struct Links: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let projectId: String
        package let locationId: String
        package let bucketId: String
    }
}

extension Google.CloudLogging.Path.Project.Location.Bucket {
    public var links: Google.CloudLogging.Path.Project.Location.Bucket.Links { .init(contract: contract, projectId: projectId, locationId: locationId, bucketId: bucketId) }
}

extension Google.CloudLogging.Path.Project.Location.Bucket.Links {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListLinksResponse {
        try await self.contract.projects.locations.buckets.links.list(
            projectId: self.projectId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Links.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        linkId: String? = nil,
        fields: String? = nil,
        bigqueryDataset: Google.CloudLogging.BigQueryDataset? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        lifecycleState: GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Links.Request.Create.LifecycleState? = nil,
        name: String? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation {
        try await self.contract.projects.locations.buckets.links.create(
            projectId: self.projectId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Links.Request.CreateQuery(linkId: linkId, fields: fields),
            GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Links.Request.Create(
                bigqueryDataset: bigqueryDataset,
                createTime: createTime,
                description: description,
                lifecycleState: lifecycleState,
                name: name
            )
        )
    }
}
