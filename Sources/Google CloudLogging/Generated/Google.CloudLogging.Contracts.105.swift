import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Project {
    public struct Log: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let projectId: String
        package let logId: String
    }
}

extension Google.CloudLogging.Path.Project {
    public func log(_ logId: String) -> Google.CloudLogging.Path.Project.Log { .init(contract: contract, projectId: projectId, logId: logId) }
}

extension Google.CloudLogging.Path.Project.Log {
    public func delete() async throws(Google.CloudLogging.Failure) { try await self.contract.projects.logs.delete(projectId: self.projectId, logId: self.logId) }
}
