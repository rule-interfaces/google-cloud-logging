import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Folder {
    public struct Log: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let folderId: String
        package let logId: String
    }
}

extension Google.CloudLogging.Path.Folder {
    public func log(_ logId: String) -> Google.CloudLogging.Path.Folder.Log { .init(contract: contract, folderId: folderId, logId: logId) }
}

extension Google.CloudLogging.Path.Folder.Log {
    public func delete() async throws(Google.CloudLogging.Failure) { try await self.contract.folders.logs.delete(folderId: self.folderId, logId: self.logId) }
}
