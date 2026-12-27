public import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.BillingAccount.Location.Bucket {
    public struct Links: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let billingAccountId: String
        package let locationId: String
        package let bucketId: String
    }
}

extension Google.CloudLogging.Path.BillingAccount.Location.Bucket {
    public var links: Google.CloudLogging.Path.BillingAccount.Location.Bucket.Links { .init(contract: contract, billingAccountId: billingAccountId, locationId: locationId, bucketId: bucketId) }
}

extension Google.CloudLogging.Path.BillingAccount.Location.Bucket.Links {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListLinksResponse {
        try await self.contract.billingAccounts.locations.buckets.links.list(
            billingAccountId: self.billingAccountId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Links.Request.ListQuery(pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Links.Request.CreateQuery,
        _ request: GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Links.Request.Create
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation {
        try await self.contract.billingAccounts.locations.buckets.links.create(billingAccountId: self.billingAccountId, locationId: self.locationId, bucketId: self.bucketId, query, request)
    }
}
