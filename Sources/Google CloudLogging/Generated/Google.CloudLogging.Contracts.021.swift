public import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.BillingAccount.Location {
    public struct SavedQueries: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let billingAccountId: String
        package let locationId: String
    }
}

extension Google.CloudLogging.Path.BillingAccount.Location {
    public var savedQueries: Google.CloudLogging.Path.BillingAccount.Location.SavedQueries { .init(contract: contract, billingAccountId: billingAccountId, locationId: locationId) }
}

extension Google.CloudLogging.Path.BillingAccount.Location.SavedQueries {
    public func list(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListSavedQueriesResponse {
        try await self.contract.billingAccounts.locations.savedQueries.list(
            billingAccountId: self.billingAccountId,
            locationId: self.locationId,
            GoogleCloudLoggingContracts1.BillingAccounts.Locations.SavedQueries.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleCloudLoggingContracts1.BillingAccounts.Locations.SavedQueries.Request.CreateQuery,
        _ request: GoogleCloudLoggingContracts1.BillingAccounts.Locations.SavedQueries.Request.Create
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.SavedQuery {
        try await self.contract.billingAccounts.locations.savedQueries.create(billingAccountId: self.billingAccountId, locationId: self.locationId, query, request)
    }
}
