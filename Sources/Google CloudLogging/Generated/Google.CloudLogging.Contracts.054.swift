public import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Folder.Location {
    public struct SavedQuery: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let folderId: String
        package let locationId: String
        package let savedQueryId: String
    }
}

extension Google.CloudLogging.Path.Folder.Location {
    public func savedQuery(_ savedQueryId: String) -> Google.CloudLogging.Path.Folder.Location.SavedQuery {
        .init(contract: contract, folderId: folderId, locationId: locationId, savedQueryId: savedQueryId)
    }
}

extension Google.CloudLogging.Path.Folder.Location.SavedQuery {
    public func get() async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.SavedQuery {
        try await self.contract.folders.locations.savedQueries.get(folderId: self.folderId, locationId: self.locationId, savedQueryId: self.savedQueryId)
    }

    public func update(
        _ query: GoogleCloudLoggingContracts1.Folders.Locations.SavedQueries.Request.UpdateQuery,
        _ request: GoogleCloudLoggingContracts1.Folders.Locations.SavedQueries.Request.Update
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.SavedQuery {
        try await self.contract.folders.locations.savedQueries.update(folderId: self.folderId, locationId: self.locationId, savedQueryId: self.savedQueryId, query, request)
    }

    public func delete() async throws(Google.CloudLogging.Failure) {
        try await self.contract.folders.locations.savedQueries.delete(folderId: self.folderId, locationId: self.locationId, savedQueryId: self.savedQueryId)
    }
}
