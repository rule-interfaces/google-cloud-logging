public import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Folder {
    public struct Sink: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let folderId: String
        package let sinkId: String
    }
}

extension Google.CloudLogging.Path.Folder {
    public func sink(_ sinkId: String) -> Google.CloudLogging.Path.Folder.Sink { .init(contract: contract, folderId: folderId, sinkId: sinkId) }
}

extension Google.CloudLogging.Path.Folder.Sink {
    public func get() async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink { try await self.contract.folders.sinks.get(folderId: self.folderId, sinkId: self.sinkId) }

    public func replace(
        _ query: GoogleCloudLoggingContracts1.Folders.Sinks.Request.ReplaceQuery,
        _ request: GoogleCloudLoggingContracts1.Folders.Sinks.Request.Replace
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink {
        try await self.contract.folders.sinks.replace(folderId: self.folderId, sinkId: self.sinkId, query, request)
    }

    public func update(
        _ query: GoogleCloudLoggingContracts1.Folders.Sinks.Request.UpdateQuery,
        _ request: GoogleCloudLoggingContracts1.Folders.Sinks.Request.Update
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink {
        try await self.contract.folders.sinks.update(folderId: self.folderId, sinkId: self.sinkId, query, request)
    }

    public func delete() async throws(Google.CloudLogging.Failure) { try await self.contract.folders.sinks.delete(folderId: self.folderId, sinkId: self.sinkId) }
}
