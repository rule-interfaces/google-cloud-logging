public import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Project.Location {
    public struct SavedQuery: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let projectId: String
        package let locationId: String
        package let savedQueryId: String
    }
}

extension Google.CloudLogging.Path.Project.Location {
    public func savedQuery(_ savedQueryId: String) -> Google.CloudLogging.Path.Project.Location.SavedQuery {
        .init(contract: contract, projectId: projectId, locationId: locationId, savedQueryId: savedQueryId)
    }
}

extension Google.CloudLogging.Path.Project.Location.SavedQuery {
    public func get() async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.SavedQuery {
        try await self.contract.projects.locations.savedQueries.get(projectId: self.projectId, locationId: self.locationId, savedQueryId: self.savedQueryId)
    }

    public func update(
        _ query: GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries.Request.UpdateQuery,
        _ request: GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries.Request.Update
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.SavedQuery {
        try await self.contract.projects.locations.savedQueries.update(projectId: self.projectId, locationId: self.locationId, savedQueryId: self.savedQueryId, query, request)
    }

    public func delete() async throws(Google.CloudLogging.Failure) {
        try await self.contract.projects.locations.savedQueries.delete(projectId: self.projectId, locationId: self.locationId, savedQueryId: self.savedQueryId)
    }
}
