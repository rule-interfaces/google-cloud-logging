public import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Project.Location.Bucket {
    public struct Views: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let projectId: String
        package let locationId: String
        package let bucketId: String
    }
}

extension Google.CloudLogging.Path.Project.Location.Bucket {
    public var views: Google.CloudLogging.Path.Project.Location.Bucket.Views { .init(contract: contract, projectId: projectId, locationId: locationId, bucketId: bucketId) }
}

extension Google.CloudLogging.Path.Project.Location.Bucket.Views {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListViewsResponse {
        try await self.contract.projects.locations.buckets.views.list(
            projectId: self.projectId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.Request.ListQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.Request.CreateQuery,
        _ request: GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Views.Request.Create
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogView {
        try await self.contract.projects.locations.buckets.views.create(projectId: self.projectId, locationId: self.locationId, bucketId: self.bucketId, query, request)
    }
}
