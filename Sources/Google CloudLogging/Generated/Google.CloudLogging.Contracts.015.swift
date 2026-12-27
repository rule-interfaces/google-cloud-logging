public import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.BillingAccount {
    public struct Sinks: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let billingAccountId: String
    }
}

extension Google.CloudLogging.Path.BillingAccount {
    public var sinks: Google.CloudLogging.Path.BillingAccount.Sinks { .init(contract: contract, billingAccountId: billingAccountId) }
}

extension Google.CloudLogging.Path.BillingAccount.Sinks {
    public func list(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListSinksResponse {
        try await self.contract.billingAccounts.sinks.list(
            billingAccountId: self.billingAccountId,
            GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.CreateQuery,
        _ request: GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.Create
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink {
        try await self.contract.billingAccounts.sinks.create(billingAccountId: self.billingAccountId, query, request)
    }
}
