import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types
public import JSON

extension Google.CloudLogging.Path.Folder.Location {
    public struct Operation: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let folderId: String
        package let locationId: String
        package let operationId: String
    }
}

extension Google.CloudLogging.Path.Folder.Location {
    public func operation(_ operationId: String) -> Google.CloudLogging.Path.Folder.Location.Operation {
        .init(contract: contract, folderId: folderId, locationId: locationId, operationId: operationId)
    }
}

extension Google.CloudLogging.Path.Folder.Location.Operation {
    public func cancel(_ request: JSON) async throws(Google.CloudLogging.Failure) {
        try await self.contract.folders.locations.operations.cancel(folderId: self.folderId, locationId: self.locationId, operationId: self.operationId, request)
    }

    public func get(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation {
        try await self.contract.folders.locations.operations.get(
            folderId: self.folderId,
            locationId: self.locationId,
            operationId: self.operationId,
            GoogleCloudLoggingContracts1.Folders.Locations.Operations.Request.GetQuery(fields: fields)
        )
    }
}
