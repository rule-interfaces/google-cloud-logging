public import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Folder {
    public struct Exclusion: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let folderId: String
        package let exclusionId: String
    }
}

extension Google.CloudLogging.Path.Folder {
    public func exclusion(_ exclusionId: String) -> Google.CloudLogging.Path.Folder.Exclusion { .init(contract: contract, folderId: folderId, exclusionId: exclusionId) }
}

extension Google.CloudLogging.Path.Folder.Exclusion {
    public func get() async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogExclusion {
        try await self.contract.folders.exclusions.get(folderId: self.folderId, exclusionId: self.exclusionId)
    }

    public func update(
        _ query: GoogleCloudLoggingContracts1.Folders.Exclusions.Request.UpdateQuery,
        _ request: GoogleCloudLoggingContracts1.Folders.Exclusions.Request.Update
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogExclusion {
        try await self.contract.folders.exclusions.update(folderId: self.folderId, exclusionId: self.exclusionId, query, request)
    }

    public func delete() async throws(Google.CloudLogging.Failure) { try await self.contract.folders.exclusions.delete(folderId: self.folderId, exclusionId: self.exclusionId) }
}
