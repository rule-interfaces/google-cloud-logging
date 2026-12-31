public import Coder
public import Google_CloudLogging_Contracts_1
public import IETF_RFC_3339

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
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListSavedQueriesResponse {
        try await self.contract.billingAccounts.locations.savedQueries.list(
            billingAccountId: self.billingAccountId,
            locationId: self.locationId,
            GoogleCloudLoggingContracts1.BillingAccounts.Locations.SavedQueries.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        savedQueryId: String? = nil,
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        displayName: String? = nil,
        loggingQuery: Google.CloudLogging.LoggingQuery? = nil,
        name: String? = nil,
        opsAnalyticsQuery: Google.CloudLogging.OpsAnalyticsQuery? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        visibility: GoogleCloudLoggingContracts1.BillingAccounts.Locations.SavedQueries.Request.Create.Visibility? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.SavedQuery {
        try await self.contract.billingAccounts.locations.savedQueries.create(
            billingAccountId: self.billingAccountId,
            locationId: self.locationId,
            GoogleCloudLoggingContracts1.BillingAccounts.Locations.SavedQueries.Request.CreateQuery(savedQueryId: savedQueryId, fields: fields),
            GoogleCloudLoggingContracts1.BillingAccounts.Locations.SavedQueries.Request.Create(
                createTime: createTime,
                description: description,
                displayName: displayName,
                loggingQuery: loggingQuery,
                name: name,
                opsAnalyticsQuery: opsAnalyticsQuery,
                updateTime: updateTime,
                visibility: visibility
            )
        )
    }
}
