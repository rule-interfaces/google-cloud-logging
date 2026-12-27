public import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Project.Location {
    public struct SavedQueries: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.CloudLogging.Path.Project.Location {
    public var savedQueries: Google.CloudLogging.Path.Project.Location.SavedQueries { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.CloudLogging.Path.Project.Location.SavedQueries {
    public func list(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListSavedQueriesResponse {
        try await self.contract.projects.locations.savedQueries.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries.Request.CreateQuery,
        _ request: GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries.Request.Create
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.SavedQuery {
        try await self.contract.projects.locations.savedQueries.create(projectId: self.projectId, locationId: self.locationId, query, request)
    }
}
