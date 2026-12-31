public import Coder
import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types
public import IETF_RFC_3339

extension Google.CloudLogging.Path.Folder.Location {
    public struct LogScopes: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let folderId: String
        package let locationId: String
    }
}

extension Google.CloudLogging.Path.Folder.Location {
    public var logScopes: Google.CloudLogging.Path.Folder.Location.LogScopes { .init(contract: contract, folderId: folderId, locationId: locationId) }
}

extension Google.CloudLogging.Path.Folder.Location.LogScopes {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListLogScopesResponse {
        try await self.contract.folders.locations.logScopes.list(
            folderId: self.folderId,
            locationId: self.locationId,
            GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        logScopeId: String? = nil,
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        name: String? = nil,
        resourceNames: [String]? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogScope {
        try await self.contract.folders.locations.logScopes.create(
            folderId: self.folderId,
            locationId: self.locationId,
            GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Request.CreateQuery(logScopeId: logScopeId, fields: fields),
            GoogleCloudLoggingContracts1.Folders.Locations.LogScopes.Request.Create(createTime: createTime, description: description, name: name, resourceNames: resourceNames, updateTime: updateTime)
        )
    }
}
