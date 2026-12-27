public import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types
public import JSON

extension Google.CloudLogging.Path.BillingAccount.Location {
    public struct Bucket: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let billingAccountId: String
        package let locationId: String
        package let bucketId: String
    }
}

extension Google.CloudLogging.Path.BillingAccount.Location {
    public func bucket(_ bucketId: String) -> Google.CloudLogging.Path.BillingAccount.Location.Bucket {
        .init(contract: contract, billingAccountId: billingAccountId, locationId: locationId, bucketId: bucketId)
    }
}

extension Google.CloudLogging.Path.BillingAccount.Location.Bucket {
    public func get() async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogBucket {
        try await self.contract.billingAccounts.locations.buckets.get(billingAccountId: self.billingAccountId, locationId: self.locationId, bucketId: self.bucketId)
    }

    public func update(
        _ query: GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Request.UpdateQuery,
        _ request: GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Request.Update
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogBucket {
        try await self.contract.billingAccounts.locations.buckets.update(billingAccountId: self.billingAccountId, locationId: self.locationId, bucketId: self.bucketId, query, request)
    }

    public func delete() async throws(Google.CloudLogging.Failure) {
        try await self.contract.billingAccounts.locations.buckets.delete(billingAccountId: self.billingAccountId, locationId: self.locationId, bucketId: self.bucketId)
    }

    public func undelete(_ request: JSON) async throws(Google.CloudLogging.Failure) {
        try await self.contract.billingAccounts.locations.buckets.undelete(billingAccountId: self.billingAccountId, locationId: self.locationId, bucketId: self.bucketId, request)
    }

    public func updateAsync(
        _ query: GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Request.UpdateAsyncQuery,
        _ request: GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Request.UpdateAsync
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation {
        try await self.contract.billingAccounts.locations.buckets.updateAsync(billingAccountId: self.billingAccountId, locationId: self.locationId, bucketId: self.bucketId, query, request)
    }
}
