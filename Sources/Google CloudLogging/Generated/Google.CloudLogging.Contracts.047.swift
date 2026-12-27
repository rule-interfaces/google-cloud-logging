public import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Folder.Location.Bucket {
    public struct Links: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let folderId: String
        package let locationId: String
        package let bucketId: String
    }
}

extension Google.CloudLogging.Path.Folder.Location.Bucket {
    public var links: Google.CloudLogging.Path.Folder.Location.Bucket.Links { .init(contract: contract, folderId: folderId, locationId: locationId, bucketId: bucketId) }
}

extension Google.CloudLogging.Path.Folder.Location.Bucket.Links {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListLinksResponse {
        try await self.contract.folders.locations.buckets.links.list(
            folderId: self.folderId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Links.Request.ListQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Links.Request.CreateQuery,
        _ request: GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Links.Request.Create
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation {
        try await self.contract.folders.locations.buckets.links.create(folderId: self.folderId, locationId: self.locationId, bucketId: self.bucketId, query, request)
    }
}
