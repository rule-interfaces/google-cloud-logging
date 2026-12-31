import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Project {
    public struct Settings: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let projectId: String
    }
}

extension Google.CloudLogging.Path.Project {
    public var settings: Google.CloudLogging.Path.Project.Settings { .init(contract: contract, projectId: projectId) }
}

extension Google.CloudLogging.Path.Project.Settings {
    public func get(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Settings {
        try await self.contract.projects.settings.get(projectId: self.projectId, GoogleCloudLoggingContracts2.Projects.Settings.Request.GetQuery(fields: fields))
    }
}
