import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Folder.Location.Bucket.View {
    public struct Logs: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let folderId: String
        package let locationId: String
        package let bucketId: String
        package let viewId: String
    }
}

extension Google.CloudLogging.Path.Folder.Location.Bucket.View {
    public var logs: Google.CloudLogging.Path.Folder.Location.Bucket.View.Logs { .init(contract: contract, folderId: folderId, locationId: locationId, bucketId: bucketId, viewId: viewId) }
}

extension Google.CloudLogging.Path.Folder.Location.Bucket.View.Logs {
    public func list(
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        resourceNames: [String]? = nil,
        fields: String? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListLogsResponse {
        try await self.contract.folders.locations.buckets.views.logs.list(
            folderId: self.folderId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            viewId: self.viewId,
            GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.Logs.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, resourceNames: resourceNames, fields: fields)
        )
    }
}
