import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.BillingAccount {
    public struct CmekSettings: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let billingAccountId: String
    }
}

extension Google.CloudLogging.Path.BillingAccount {
    public var cmekSettings: Google.CloudLogging.Path.BillingAccount.CmekSettings { .init(contract: contract, billingAccountId: billingAccountId) }
}

extension Google.CloudLogging.Path.BillingAccount.CmekSettings {
    public func get(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.CmekSettings {
        try await self.contract.billingAccounts.cmekSettings.get(billingAccountId: self.billingAccountId, GoogleCloudLoggingContracts1.BillingAccounts.CmekSettings.Request.GetQuery(fields: fields))
    }
}
