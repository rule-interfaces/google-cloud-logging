public import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Project {
    public struct Sinks: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let projectId: String
    }
}

extension Google.CloudLogging.Path.Project {
    public var sinks: Google.CloudLogging.Path.Project.Sinks { .init(contract: contract, projectId: projectId) }
}

extension Google.CloudLogging.Path.Project.Sinks {
    public func list(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListSinksResponse {
        try await self.contract.projects.sinks.list(projectId: self.projectId, GoogleCloudLoggingContracts2.Projects.Sinks.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken))
    }

    public func create(
        _ query: GoogleCloudLoggingContracts2.Projects.Sinks.Request.CreateQuery,
        _ request: GoogleCloudLoggingContracts2.Projects.Sinks.Request.Create
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink {
        try await self.contract.projects.sinks.create(projectId: self.projectId, query, request)
    }
}
