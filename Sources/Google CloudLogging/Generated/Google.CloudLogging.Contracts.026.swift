public import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.BillingAccount.Location.Bucket {
    public struct View: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let billingAccountId: String
        package let locationId: String
        package let bucketId: String
        package let viewId: String
    }
}

extension Google.CloudLogging.Path.BillingAccount.Location.Bucket {
    public func view(_ viewId: String) -> Google.CloudLogging.Path.BillingAccount.Location.Bucket.View {
        .init(contract: contract, billingAccountId: billingAccountId, locationId: locationId, bucketId: bucketId, viewId: viewId)
    }
}

extension Google.CloudLogging.Path.BillingAccount.Location.Bucket.View {
    public func get() async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogView {
        try await self.contract.billingAccounts.locations.buckets.views.get(billingAccountId: self.billingAccountId, locationId: self.locationId, bucketId: self.bucketId, viewId: self.viewId)
    }

    public func update(
        _ query: GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Request.UpdateQuery,
        _ request: GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Views.Request.Update
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogView {
        try await self.contract.billingAccounts.locations.buckets.views.update(
            billingAccountId: self.billingAccountId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            viewId: self.viewId,
            query,
            request
        )
    }

    public func delete() async throws(Google.CloudLogging.Failure) {
        try await self.contract.billingAccounts.locations.buckets.views.delete(billingAccountId: self.billingAccountId, locationId: self.locationId, bucketId: self.bucketId, viewId: self.viewId)
    }
}
