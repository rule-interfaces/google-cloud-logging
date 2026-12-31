import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Project {
    public struct CmekSettings: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let projectId: String
    }
}

extension Google.CloudLogging.Path.Project {
    public var cmekSettings: Google.CloudLogging.Path.Project.CmekSettings { .init(contract: contract, projectId: projectId) }
}

extension Google.CloudLogging.Path.Project.CmekSettings {
    public func get(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.CmekSettings {
        try await self.contract.projects.cmekSettings.get(projectId: self.projectId, GoogleCloudLoggingContracts2.Projects.CmekSettings.Request.GetQuery(fields: fields))
    }
}
