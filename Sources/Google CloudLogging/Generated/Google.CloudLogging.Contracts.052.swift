public import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Folder.Location {
    public struct LogScope: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let folderId: String
        package let locationId: String
        package let logScopeId: String
    }
}

extension Google.CloudLogging.Path.Folder.Location {
    public func logScope(_ logScopeId: String) -> Google.CloudLogging.Path.Folder.Location.LogScope { .init(contract: contract, folderId: folderId, locationId: locationId, logScopeId: logScopeId) }
}

extension Google.CloudLogging.Path.Folder.Location.LogScope {
    public func get() async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogScope {
        try await self.contract.folders.locations.logScopes.get(folderId: self.folderId, locationId: self.locationId, logScopeId: self.logScopeId)
    }

    public func update(
        _ query: GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Request.UpdateQuery,
        _ request: GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Request.Update
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogScope {
        try await self.contract.folders.locations.logScopes.update(folderId: self.folderId, locationId: self.locationId, logScopeId: self.logScopeId, query, request)
    }

    public func delete() async throws(Google.CloudLogging.Failure) {
        try await self.contract.folders.locations.logScopes.delete(folderId: self.folderId, locationId: self.locationId, logScopeId: self.logScopeId)
    }
}
