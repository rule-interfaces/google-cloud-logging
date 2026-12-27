public import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.BillingAccount {
    public struct Sink: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let billingAccountId: String
        package let sinkId: String
    }
}

extension Google.CloudLogging.Path.BillingAccount {
    public func sink(_ sinkId: String) -> Google.CloudLogging.Path.BillingAccount.Sink { .init(contract: contract, billingAccountId: billingAccountId, sinkId: sinkId) }
}

extension Google.CloudLogging.Path.BillingAccount.Sink {
    public func get() async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink {
        try await self.contract.billingAccounts.sinks.get(billingAccountId: self.billingAccountId, sinkId: self.sinkId)
    }

    public func replace(
        _ query: GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.ReplaceQuery,
        _ request: GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.Replace
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink {
        try await self.contract.billingAccounts.sinks.replace(billingAccountId: self.billingAccountId, sinkId: self.sinkId, query, request)
    }

    public func update(
        _ query: GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.UpdateQuery,
        _ request: GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.Update
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink {
        try await self.contract.billingAccounts.sinks.update(billingAccountId: self.billingAccountId, sinkId: self.sinkId, query, request)
    }

    public func delete() async throws(Google.CloudLogging.Failure) { try await self.contract.billingAccounts.sinks.delete(billingAccountId: self.billingAccountId, sinkId: self.sinkId) }
}
