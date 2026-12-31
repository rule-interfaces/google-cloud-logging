import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types
public import JSON

extension Google.CloudLogging.Path.Parent.Location {
    public struct Operation: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let parentType: String
        package let parentId: String
        package let locationId: String
        package let operationId: String
    }
}

extension Google.CloudLogging.Path.Parent.Location {
    public func operation(_ operationId: String) -> Google.CloudLogging.Path.Parent.Location.Operation {
        .init(contract: contract, parentType: parentType, parentId: parentId, locationId: locationId, operationId: operationId)
    }
}

extension Google.CloudLogging.Path.Parent.Location.Operation {
    public func cancel(_ request: JSON) async throws(Google.CloudLogging.Failure) {
        try await self.contract.locations.operations.cancel(parentType: self.parentType, parentId: self.parentId, locationId: self.locationId, operationId: self.operationId, request)
    }

    public func get(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation {
        try await self.contract.locations.operations.get(
            parentType: self.parentType,
            parentId: self.parentId,
            locationId: self.locationId,
            operationId: self.operationId,
            GoogleCloudLoggingContracts1.Locations.Operations.Request.GetQuery(fields: fields)
        )
    }
}
