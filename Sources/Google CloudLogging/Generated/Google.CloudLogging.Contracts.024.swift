public import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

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
    public func list(pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListViewsResponse {
        try await self.contract.billingAccounts.locations.buckets.views.list(
            billingAccountId: self.billingAccountId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Request.ListQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Request.CreateQuery,
        _ request: GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Request.Create
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogView {
        try await self.contract.billingAccounts.locations.buckets.views.create(billingAccountId: self.billingAccountId, locationId: self.locationId, bucketId: self.bucketId, query, request)
    }
}
