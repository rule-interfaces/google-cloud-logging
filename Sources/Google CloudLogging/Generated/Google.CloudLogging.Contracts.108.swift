public import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Project {
    public struct Sink: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let projectId: String
        package let sinkId: String
    }
}

extension Google.CloudLogging.Path.Project {
    public func sink(_ sinkId: String) -> Google.CloudLogging.Path.Project.Sink { .init(contract: contract, projectId: projectId, sinkId: sinkId) }
}

extension Google.CloudLogging.Path.Project.Sink {
    public func get() async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink { try await self.contract.projects.sinks.get(projectId: self.projectId, sinkId: self.sinkId) }

    public func replace(
        _ query: GoogleCloudLoggingContracts2.Projects.Sinks.Request.ReplaceQuery,
        _ request: GoogleCloudLoggingContracts2.Projects.Sinks.Request.Replace
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink {
        try await self.contract.projects.sinks.replace(projectId: self.projectId, sinkId: self.sinkId, query, request)
    }

    public func update(
        _ query: GoogleCloudLoggingContracts2.Projects.Sinks.Request.UpdateQuery,
        _ request: GoogleCloudLoggingContracts2.Projects.Sinks.Request.Update
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink {
        try await self.contract.projects.sinks.update(projectId: self.projectId, sinkId: self.sinkId, query, request)
    }

    public func delete() async throws(Google.CloudLogging.Failure) { try await self.contract.projects.sinks.delete(projectId: self.projectId, sinkId: self.sinkId) }
}
