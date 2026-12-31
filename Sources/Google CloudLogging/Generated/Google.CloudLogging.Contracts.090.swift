import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Project {
    public struct Location: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.CloudLogging.Path.Project {
    public func location(_ locationId: String) -> Google.CloudLogging.Path.Project.Location { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.CloudLogging.Path.Project.Location {
    public func get(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Location {
        try await self.contract.projects.locations.get(projectId: self.projectId, locationId: self.locationId, GoogleCloudLoggingContracts2.Projects.Locations.Request.GetQuery(fields: fields))
    }
}
