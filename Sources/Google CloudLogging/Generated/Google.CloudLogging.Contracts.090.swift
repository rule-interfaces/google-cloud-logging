public import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Project {
    public struct Exclusion: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let projectId: String
        package let exclusionId: String
    }
}

extension Google.CloudLogging.Path.Project {
    public func exclusion(_ exclusionId: String) -> Google.CloudLogging.Path.Project.Exclusion { .init(contract: contract, projectId: projectId, exclusionId: exclusionId) }
}

extension Google.CloudLogging.Path.Project.Exclusion {
    public func get() async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogExclusion {
        try await self.contract.projects.exclusions.get(projectId: self.projectId, exclusionId: self.exclusionId)
    }

    public func update(
        _ query: GoogleCloudLoggingContracts2.Projects.Exclusions.Request.UpdateQuery,
        _ request: GoogleCloudLoggingContracts2.Projects.Exclusions.Request.Update
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogExclusion {
        try await self.contract.projects.exclusions.update(projectId: self.projectId, exclusionId: self.exclusionId, query, request)
    }

    public func delete() async throws(Google.CloudLogging.Failure) { try await self.contract.projects.exclusions.delete(projectId: self.projectId, exclusionId: self.exclusionId) }
}
