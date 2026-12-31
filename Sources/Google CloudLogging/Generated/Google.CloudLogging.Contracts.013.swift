import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.BillingAccount {
    public struct Logs: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let billingAccountId: String
    }
}

extension Google.CloudLogging.Path.BillingAccount {
    public var logs: Google.CloudLogging.Path.BillingAccount.Logs { .init(contract: contract, billingAccountId: billingAccountId) }
}

extension Google.CloudLogging.Path.BillingAccount.Logs {
    public func list(
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        resourceNames: [String]? = nil,
        fields: String? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListLogsResponse {
        try await self.contract.billingAccounts.logs.list(
            billingAccountId: self.billingAccountId,
            GoogleCloudLoggingContracts1.BillingAccounts.Logs.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, resourceNames: resourceNames, fields: fields)
        )
    }
}
