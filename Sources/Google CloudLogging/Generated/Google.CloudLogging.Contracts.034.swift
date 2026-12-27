public import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Folder {
    public struct Settings: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let folderId: String
    }
}

extension Google.CloudLogging.Path.Folder {
    public var settings: Google.CloudLogging.Path.Folder.Settings { .init(contract: contract, folderId: folderId) }
}

extension Google.CloudLogging.Path.Folder.Settings {
    public func get() async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Settings { try await self.contract.folders.settings.get(folderId: self.folderId) }

    public func update(
        _ query: GoogleCloudLoggingContracts1.Folders.Settings.Request.UpdateQuery,
        _ request: GoogleCloudLoggingContracts1.Folders.Settings.Request.Update
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Settings {
        try await self.contract.folders.settings.update(folderId: self.folderId, query, request)
    }
}
