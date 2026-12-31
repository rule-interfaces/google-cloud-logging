import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Folder.Location {
    public struct Operations: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let folderId: String
        package let locationId: String
    }
}

extension Google.CloudLogging.Path.Folder.Location {
    public var operations: Google.CloudLogging.Path.Folder.Location.Operations { .init(contract: contract, folderId: folderId, locationId: locationId) }
}

extension Google.CloudLogging.Path.Folder.Location.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListOperationsResponse {
        try await self.contract.folders.locations.operations.list(
            folderId: self.folderId,
            locationId: self.locationId,
            GoogleCloudLoggingContracts1.Folders.Locations.Operations.Request.ListQuery(
                filter: filter,
                pageSize: pageSize,
                pageToken: pageToken,
                returnPartialSuccess: returnPartialSuccess,
                fields: fields
            )
        )
    }
}
