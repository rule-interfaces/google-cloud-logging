public import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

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
    public func list(pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListLinksResponse {
        try await self.contract.projects.locations.buckets.links.list(
            projectId: self.projectId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Links.Request.ListQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Links.Request.CreateQuery,
        _ request: GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Links.Request.Create
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation {
        try await self.contract.projects.locations.buckets.links.create(projectId: self.projectId, locationId: self.locationId, bucketId: self.bucketId, query, request)
    }
}
