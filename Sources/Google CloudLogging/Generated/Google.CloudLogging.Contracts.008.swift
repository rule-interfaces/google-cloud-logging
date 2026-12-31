public import Google_CloudLogging_Types

extension Google.CloudLogging.Path {
    public struct BillingAccount: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let billingAccountId: String
    }
}

extension Google.CloudLogging.Path {
    public func billingAccount(_ billingAccountId: String) -> Google.CloudLogging.Path.BillingAccount { .init(contract: contract, billingAccountId: billingAccountId) }
}
