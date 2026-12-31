import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Folder {
    public struct Location: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let folderId: String
        package let locationId: String
    }
}

extension Google.CloudLogging.Path.Folder {
    public func location(_ locationId: String) -> Google.CloudLogging.Path.Folder.Location { .init(contract: contract, folderId: folderId, locationId: locationId) }
}

extension Google.CloudLogging.Path.Folder.Location {
    public func get(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Location {
        try await self.contract.folders.locations.get(folderId: self.folderId, locationId: self.locationId, GoogleCloudLoggingContracts1.Folders.Locations.Request.GetQuery(fields: fields))
    }
}
