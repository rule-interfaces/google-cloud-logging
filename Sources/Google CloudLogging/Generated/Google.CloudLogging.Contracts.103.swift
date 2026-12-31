import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types
public import JSON

extension Google.CloudLogging.Path.Project.Location {
    public struct Operation: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let projectId: String
        package let locationId: String
        package let operationId: String
    }
}

extension Google.CloudLogging.Path.Project.Location {
    public func operation(_ operationId: String) -> Google.CloudLogging.Path.Project.Location.Operation {
        .init(contract: contract, projectId: projectId, locationId: locationId, operationId: operationId)
    }
}

extension Google.CloudLogging.Path.Project.Location.Operation {
    public func cancel(_ request: JSON) async throws(Google.CloudLogging.Failure) {
        try await self.contract.projects.locations.operations.cancel(projectId: self.projectId, locationId: self.locationId, operationId: self.operationId, request)
    }

    public func get(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation {
        try await self.contract.projects.locations.operations.get(
            projectId: self.projectId,
            locationId: self.locationId,
            operationId: self.operationId,
            GoogleCloudLoggingContracts2.Projects.Locations.Operations.Request.GetQuery(fields: fields)
        )
    }
}
