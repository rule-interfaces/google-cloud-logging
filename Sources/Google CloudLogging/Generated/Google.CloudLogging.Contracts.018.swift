public import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.BillingAccount.Location {
    public struct Buckets: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let billingAccountId: String
        package let locationId: String
    }
}

extension Google.CloudLogging.Path.BillingAccount.Location {
    public var buckets: Google.CloudLogging.Path.BillingAccount.Location.Buckets { .init(contract: contract, billingAccountId: billingAccountId, locationId: locationId) }
}

extension Google.CloudLogging.Path.BillingAccount.Location.Buckets {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListBucketsResponse {
        try await self.contract.billingAccounts.locations.buckets.list(
            billingAccountId: self.billingAccountId,
            locationId: self.locationId,
            GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Request.ListQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Request.CreateQuery,
        _ request: GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Request.Create
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogBucket {
        try await self.contract.billingAccounts.locations.buckets.create(billingAccountId: self.billingAccountId, locationId: self.locationId, query, request)
    }

    public func createAsync(
        _ query: GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Request.CreateAsyncQuery,
        _ request: GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Request.CreateAsync
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation {
        try await self.contract.billingAccounts.locations.buckets.createAsync(billingAccountId: self.billingAccountId, locationId: self.locationId, query, request)
    }
}
