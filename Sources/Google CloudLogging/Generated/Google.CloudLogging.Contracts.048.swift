public import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Folder.Location.Bucket {
    public struct Views: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let folderId: String
        package let locationId: String
        package let bucketId: String
    }
}

extension Google.CloudLogging.Path.Folder.Location.Bucket {
    public var views: Google.CloudLogging.Path.Folder.Location.Bucket.Views { .init(contract: contract, folderId: folderId, locationId: locationId, bucketId: bucketId) }
}

extension Google.CloudLogging.Path.Folder.Location.Bucket.Views {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListViewsResponse {
        try await self.contract.folders.locations.buckets.views.list(
            folderId: self.folderId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.Request.ListQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.Request.CreateQuery,
        _ request: GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.Request.Create
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogView {
        try await self.contract.folders.locations.buckets.views.create(folderId: self.folderId, locationId: self.locationId, bucketId: self.bucketId, query, request)
    }
}
