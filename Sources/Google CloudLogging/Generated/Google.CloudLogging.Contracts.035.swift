import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Folder {
    public struct Locations: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let folderId: String
    }
}

extension Google.CloudLogging.Path.Folder {
    public var locations: Google.CloudLogging.Path.Folder.Locations { .init(contract: contract, folderId: folderId) }
}

extension Google.CloudLogging.Path.Folder.Locations {
    public func list(
        extraLocationTypes: [String]? = nil,
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListLocationsResponse {
        try await self.contract.folders.locations.list(
            folderId: self.folderId,
            GoogleCloudLoggingContracts1.Folders.Locations.Request.ListQuery(extraLocationTypes: extraLocationTypes, filter: filter, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }
}
