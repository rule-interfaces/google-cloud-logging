import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.BillingAccount.Location.Bucket {
    public struct Link: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let billingAccountId: String
        package let locationId: String
        package let bucketId: String
        package let linkId: String
    }
}

extension Google.CloudLogging.Path.BillingAccount.Location.Bucket {
    public func link(_ linkId: String) -> Google.CloudLogging.Path.BillingAccount.Location.Bucket.Link {
        .init(contract: contract, billingAccountId: billingAccountId, locationId: locationId, bucketId: bucketId, linkId: linkId)
    }
}

extension Google.CloudLogging.Path.BillingAccount.Location.Bucket.Link {
    public func get(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Link {
        try await self.contract.billingAccounts.locations.buckets.links.get(
            billingAccountId: self.billingAccountId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            linkId: self.linkId,
            GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Links.Request.GetQuery(fields: fields)
        )
    }

    public func delete(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation {
        try await self.contract.billingAccounts.locations.buckets.links.delete(
            billingAccountId: self.billingAccountId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            linkId: self.linkId,
            GoogleCloudLoggingContracts1.BillingAccounts.Locations.Buckets.Links.Request.DeleteQuery(fields: fields)
        )
    }
}
