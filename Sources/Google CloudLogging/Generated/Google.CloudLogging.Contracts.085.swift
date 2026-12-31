import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Project {
    public struct Locations: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let projectId: String
    }
}

extension Google.CloudLogging.Path.Project {
    public var locations: Google.CloudLogging.Path.Project.Locations { .init(contract: contract, projectId: projectId) }
}

extension Google.CloudLogging.Path.Project.Locations {
    public func list(
        extraLocationTypes: [String]? = nil,
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListLocationsResponse {
        try await self.contract.projects.locations.list(
            projectId: self.projectId,
            GoogleCloudLoggingContracts2.Projects.Locations.Request.ListQuery(extraLocationTypes: extraLocationTypes, filter: filter, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }
}
