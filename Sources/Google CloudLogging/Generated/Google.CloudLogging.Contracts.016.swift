public import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.BillingAccount {
    public struct Exclusion: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let billingAccountId: String
        package let exclusionId: String
    }
}

extension Google.CloudLogging.Path.BillingAccount {
    public func exclusion(_ exclusionId: String) -> Google.CloudLogging.Path.BillingAccount.Exclusion { .init(contract: contract, billingAccountId: billingAccountId, exclusionId: exclusionId) }
}

extension Google.CloudLogging.Path.BillingAccount.Exclusion {
    public func get() async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogExclusion {
        try await self.contract.billingAccounts.exclusions.get(billingAccountId: self.billingAccountId, exclusionId: self.exclusionId)
    }

    public func update(
        _ query: GoogleCloudLoggingContracts1.BillingAccounts.Exclusions.Request.UpdateQuery,
        _ request: GoogleCloudLoggingContracts1.BillingAccounts.Exclusions.Request.Update
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogExclusion {
        try await self.contract.billingAccounts.exclusions.update(billingAccountId: self.billingAccountId, exclusionId: self.exclusionId, query, request)
    }

    public func delete() async throws(Google.CloudLogging.Failure) {
        try await self.contract.billingAccounts.exclusions.delete(billingAccountId: self.billingAccountId, exclusionId: self.exclusionId)
    }
}
