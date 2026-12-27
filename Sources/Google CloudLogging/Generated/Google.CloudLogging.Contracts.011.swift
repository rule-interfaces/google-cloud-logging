import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.BillingAccount {
    public struct Settings: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let billingAccountId: String
    }
}

extension Google.CloudLogging.Path.BillingAccount {
    public var settings: Google.CloudLogging.Path.BillingAccount.Settings { .init(contract: contract, billingAccountId: billingAccountId) }
}

extension Google.CloudLogging.Path.BillingAccount.Settings {
    public func get() async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Settings { try await self.contract.billingAccounts.settings.get(billingAccountId: self.billingAccountId) }
}
