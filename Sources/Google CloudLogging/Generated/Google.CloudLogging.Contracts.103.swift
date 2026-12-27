public import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Project.Location {
    public struct LogScope: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let projectId: String
        package let locationId: String
        package let logScopeId: String
    }
}

extension Google.CloudLogging.Path.Project.Location {
    public func logScope(_ logScopeId: String) -> Google.CloudLogging.Path.Project.Location.LogScope {
        .init(contract: contract, projectId: projectId, locationId: locationId, logScopeId: logScopeId)
    }
}

extension Google.CloudLogging.Path.Project.Location.LogScope {
    public func get() async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogScope {
        try await self.contract.projects.locations.logScopes.get(projectId: self.projectId, locationId: self.locationId, logScopeId: self.logScopeId)
    }

    public func update(
        _ query: GoogleCloudLoggingContracts2.Projects.Locations.LogScopes.Request.UpdateQuery,
        _ request: GoogleCloudLoggingContracts2.Projects.Locations.LogScopes.Request.Update
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogScope {
        try await self.contract.projects.locations.logScopes.update(projectId: self.projectId, locationId: self.locationId, logScopeId: self.logScopeId, query, request)
    }

    public func delete() async throws(Google.CloudLogging.Failure) {
        try await self.contract.projects.locations.logScopes.delete(projectId: self.projectId, locationId: self.locationId, logScopeId: self.logScopeId)
    }
}
