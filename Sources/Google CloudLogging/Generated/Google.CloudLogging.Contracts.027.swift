import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types
public import JSON

extension Google.CloudLogging.Path.BillingAccount.Location {
    public struct Operation: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let billingAccountId: String
        package let locationId: String
        package let operationId: String
    }
}

extension Google.CloudLogging.Path.BillingAccount.Location {
    public func operation(_ operationId: String) -> Google.CloudLogging.Path.BillingAccount.Location.Operation {
        .init(contract: contract, billingAccountId: billingAccountId, locationId: locationId, operationId: operationId)
    }
}

extension Google.CloudLogging.Path.BillingAccount.Location.Operation {
    public func cancel(_ request: JSON) async throws(Google.CloudLogging.Failure) {
        try await self.contract.billingAccounts.locations.operations.cancel(billingAccountId: self.billingAccountId, locationId: self.locationId, operationId: self.operationId, request)
    }

    public func get(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation {
        try await self.contract.billingAccounts.locations.operations.get(
            billingAccountId: self.billingAccountId,
            locationId: self.locationId,
            operationId: self.operationId,
            GoogleCloudLoggingContracts1.BillingAccounts.Locations.Operations.Request.GetQuery(fields: fields)
        )
    }
}
