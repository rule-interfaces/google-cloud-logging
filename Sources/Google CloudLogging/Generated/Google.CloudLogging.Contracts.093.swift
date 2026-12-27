public import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Project.Location {
    public struct LogScopes: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.CloudLogging.Path.Project.Location {
    public var logScopes: Google.CloudLogging.Path.Project.Location.LogScopes { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.CloudLogging.Path.Project.Location.LogScopes {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListLogScopesResponse {
        try await self.contract.projects.locations.logScopes.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleCloudLoggingContracts2.Projects.Locations.LogScopes.Request.ListQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleCloudLoggingContracts2.Projects.Locations.LogScopes.Request.CreateQuery,
        _ request: GoogleCloudLoggingContracts2.Projects.Locations.LogScopes.Request.Create
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogScope {
        try await self.contract.projects.locations.logScopes.create(projectId: self.projectId, locationId: self.locationId, query, request)
    }
}
