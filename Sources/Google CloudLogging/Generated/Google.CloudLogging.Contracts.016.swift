import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.BillingAccount {
    public struct Location: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let billingAccountId: String
        package let locationId: String
    }
}

extension Google.CloudLogging.Path.BillingAccount {
    public func location(_ locationId: String) -> Google.CloudLogging.Path.BillingAccount.Location { .init(contract: contract, billingAccountId: billingAccountId, locationId: locationId) }
}

extension Google.CloudLogging.Path.BillingAccount.Location {
    public func get(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Location {
        try await self.contract.billingAccounts.locations.get(
            billingAccountId: self.billingAccountId,
            locationId: self.locationId,
            GoogleCloudLoggingContracts1.BillingAccounts.Locations.Request.GetQuery(fields: fields)
        )
    }
}
