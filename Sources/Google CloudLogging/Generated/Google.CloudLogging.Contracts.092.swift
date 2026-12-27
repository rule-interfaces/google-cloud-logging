public import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Project.Location {
    public struct Buckets: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.CloudLogging.Path.Project.Location {
    public var buckets: Google.CloudLogging.Path.Project.Location.Buckets { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.CloudLogging.Path.Project.Location.Buckets {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListBucketsResponse {
        try await self.contract.projects.locations.buckets.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Request.ListQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Request.CreateQuery,
        _ request: GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Request.Create
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogBucket {
        try await self.contract.projects.locations.buckets.create(projectId: self.projectId, locationId: self.locationId, query, request)
    }

    public func createAsync(
        _ query: GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Request.CreateAsyncQuery,
        _ request: GoogleCloudLoggingContracts2.Projects.Locations.Buckets.Request.CreateAsync
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation {
        try await self.contract.projects.locations.buckets.createAsync(projectId: self.projectId, locationId: self.locationId, query, request)
    }
}
