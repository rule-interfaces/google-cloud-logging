public import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Folder.Location {
    public struct SavedQueries: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let folderId: String
        package let locationId: String
    }
}

extension Google.CloudLogging.Path.Folder.Location {
    public var savedQueries: Google.CloudLogging.Path.Folder.Location.SavedQueries { .init(contract: contract, folderId: folderId, locationId: locationId) }
}

extension Google.CloudLogging.Path.Folder.Location.SavedQueries {
    public func list(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListSavedQueriesResponse {
        try await self.contract.folders.locations.savedQueries.list(
            folderId: self.folderId,
            locationId: self.locationId,
            GoogleCloudLoggingContracts1.Folders.Locations.SavedQueries.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleCloudLoggingContracts1.Folders.Locations.SavedQueries.Request.CreateQuery,
        _ request: GoogleCloudLoggingContracts1.Folders.Locations.SavedQueries.Request.Create
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.SavedQuery {
        try await self.contract.folders.locations.savedQueries.create(folderId: self.folderId, locationId: self.locationId, query, request)
    }
}
