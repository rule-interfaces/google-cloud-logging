import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Folder {
    public struct CmekSettings: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let folderId: String
    }
}

extension Google.CloudLogging.Path.Folder {
    public var cmekSettings: Google.CloudLogging.Path.Folder.CmekSettings { .init(contract: contract, folderId: folderId) }
}

extension Google.CloudLogging.Path.Folder.CmekSettings {
    public func get(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.CmekSettings {
        try await self.contract.folders.cmekSettings.get(folderId: self.folderId, GoogleCloudLoggingContracts1.Folders.CmekSettings.Request.GetQuery(fields: fields))
    }
}
