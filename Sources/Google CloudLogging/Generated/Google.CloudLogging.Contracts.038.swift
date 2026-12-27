public import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Folder {
    public struct Sinks: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let folderId: String
    }
}

extension Google.CloudLogging.Path.Folder {
    public var sinks: Google.CloudLogging.Path.Folder.Sinks { .init(contract: contract, folderId: folderId) }
}

extension Google.CloudLogging.Path.Folder.Sinks {
    public func list(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListSinksResponse {
        try await self.contract.folders.sinks.list(folderId: self.folderId, GoogleCloudLoggingContracts1.Folders.Sinks.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken))
    }

    public func create(
        _ query: GoogleCloudLoggingContracts1.Folders.Sinks.Request.CreateQuery,
        _ request: GoogleCloudLoggingContracts1.Folders.Sinks.Request.Create
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink {
        try await self.contract.folders.sinks.create(folderId: self.folderId, query, request)
    }
}
