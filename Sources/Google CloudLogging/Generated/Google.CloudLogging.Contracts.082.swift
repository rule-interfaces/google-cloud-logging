public import Google_CloudLogging_Types

extension Google.CloudLogging.Path {
    public struct Project: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let projectId: String
    }
}

extension Google.CloudLogging.Path {
    public func project(_ projectId: String) -> Google.CloudLogging.Path.Project { .init(contract: contract, projectId: projectId) }
}
