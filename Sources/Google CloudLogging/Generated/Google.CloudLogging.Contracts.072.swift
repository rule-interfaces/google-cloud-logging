public import Coder
import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types
public import IETF_RFC_3339

extension Google.CloudLogging.Path.Organization.Location.Bucket {
    public struct Views: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let organizationId: String
        package let locationId: String
        package let bucketId: String
    }
}

extension Google.CloudLogging.Path.Organization.Location.Bucket {
    public var views: Google.CloudLogging.Path.Organization.Location.Bucket.Views { .init(contract: contract, organizationId: organizationId, locationId: locationId, bucketId: bucketId) }
}

extension Google.CloudLogging.Path.Organization.Location.Bucket.Views {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListViewsResponse {
        try await self.contract.organizations.locations.buckets.views.list(
            organizationId: self.organizationId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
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
        try await self.contract.organizations.locations.buckets.views.create(
            organizationId: self.organizationId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.CreateQuery(viewId: viewId, fields: fields),
            GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.Create(createTime: createTime, description: description, filter: filter, name: name, updateTime: updateTime)
        )
    }
}
