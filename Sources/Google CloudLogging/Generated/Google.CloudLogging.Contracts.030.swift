import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.BillingAccount {
    public struct Log: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let billingAccountId: String
        package let logId: String
    }
}

extension Google.CloudLogging.Path.BillingAccount {
    public func log(_ logId: String) -> Google.CloudLogging.Path.BillingAccount.Log { .init(contract: contract, billingAccountId: billingAccountId, logId: logId) }
}

extension Google.CloudLogging.Path.BillingAccount.Log {
    public func delete() async throws(Google.CloudLogging.Failure) { try await self.contract.billingAccounts.logs.delete(billingAccountId: self.billingAccountId, logId: self.logId) }
}
