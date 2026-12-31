import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.BillingAccount.Location {
    public struct RecentQueries: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let billingAccountId: String
        package let locationId: String
    }
}

extension Google.CloudLogging.Path.BillingAccount.Location {
    public var recentQueries: Google.CloudLogging.Path.BillingAccount.Location.RecentQueries { .init(contract: contract, billingAccountId: billingAccountId, locationId: locationId) }
}

extension Google.CloudLogging.Path.BillingAccount.Location.RecentQueries {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListRecentQueriesResponse {
        try await self.contract.billingAccounts.locations.recentQueries.list(
            billingAccountId: self.billingAccountId,
            locationId: self.locationId,
            GoogleCloudLoggingContracts1.BillingAccounts.Locations.RecentQueries.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }
}
