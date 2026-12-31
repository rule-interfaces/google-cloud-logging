public import Coder
import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types
public import IETF_RFC_3339

extension Google.CloudLogging.Path.BillingAccount.Location.Bucket {
    public struct Views: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let billingAccountId: String
        package let locationId: String
        package let bucketId: String
    }
}

extension Google.CloudLogging.Path.BillingAccount.Location.Bucket {
    public var views: Google.CloudLogging.Path.BillingAccount.Location.Bucket.Views { .init(contract: contract, billingAccountId: billingAccountId, locationId: locationId, bucketId: bucketId) }
}

extension Google.CloudLogging.Path.BillingAccount.Location.Bucket.Views {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListViewsResponse {
        try await self.contract.billingAccounts.locations.buckets.views.list(
            billingAccountId: self.billingAccountId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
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
        try await self.contract.billingAccounts.locations.buckets.views.create(
            billingAccountId: self.billingAccountId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Request.CreateQuery(viewId: viewId, fields: fields),
            GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Request.Create(createTime: createTime, description: description, filter: filter, name: name, updateTime: updateTime)
        )
    }
}
