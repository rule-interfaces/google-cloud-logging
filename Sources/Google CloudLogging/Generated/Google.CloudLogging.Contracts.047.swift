public import Coder
import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types
public import IETF_RFC_3339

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
    public func list(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListViewsResponse {
        try await self.contract.folders.locations.buckets.views.list(
            folderId: self.folderId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        viewId: String? = nil,
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        filter: String? = nil,
        name: String? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogView {
        try await self.contract.folders.locations.buckets.views.create(
            folderId: self.folderId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.Request.CreateQuery(viewId: viewId, fields: fields),
            GoogleCloudLoggingContracts1.Folders.Locations.Buckets.Views.Request.Create(createTime: createTime, description: description, filter: filter, name: name, updateTime: updateTime)
        )
    }
}
