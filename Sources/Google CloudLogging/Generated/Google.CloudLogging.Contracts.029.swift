public import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.BillingAccount.Location {
    public struct SavedQuery: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let billingAccountId: String
        package let locationId: String
        package let savedQueryId: String
    }
}

extension Google.CloudLogging.Path.BillingAccount.Location {
    public func savedQuery(_ savedQueryId: String) -> Google.CloudLogging.Path.BillingAccount.Location.SavedQuery {
        .init(contract: contract, billingAccountId: billingAccountId, locationId: locationId, savedQueryId: savedQueryId)
    }
}

extension Google.CloudLogging.Path.BillingAccount.Location.SavedQuery {
    public func get() async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.SavedQuery {
        try await self.contract.billingAccounts.locations.savedQueries.get(billingAccountId: self.billingAccountId, locationId: self.locationId, savedQueryId: self.savedQueryId)
    }

    public func update(
        _ query: GoogleCloudLoggingContracts1.BillingAccounts.Locations.SavedQueries.Request.UpdateQuery,
        _ request: GoogleCloudLoggingContracts1.BillingAccounts.Locations.SavedQueries.Request.Update
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.SavedQuery {
        try await self.contract.billingAccounts.locations.savedQueries.update(billingAccountId: self.billingAccountId, locationId: self.locationId, savedQueryId: self.savedQueryId, query, request)
    }

    public func delete() async throws(Google.CloudLogging.Failure) {
        try await self.contract.billingAccounts.locations.savedQueries.delete(billingAccountId: self.billingAccountId, locationId: self.locationId, savedQueryId: self.savedQueryId)
    }
}
