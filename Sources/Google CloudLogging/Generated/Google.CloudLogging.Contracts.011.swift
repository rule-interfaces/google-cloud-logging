public import Coder
import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types
public import IETF_RFC_3339

extension Google.CloudLogging.Path.BillingAccount {
    public struct Exclusions: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let billingAccountId: String
    }
}

extension Google.CloudLogging.Path.BillingAccount {
    public var exclusions: Google.CloudLogging.Path.BillingAccount.Exclusions { .init(contract: contract, billingAccountId: billingAccountId) }
}

extension Google.CloudLogging.Path.BillingAccount.Exclusions {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListExclusionsResponse {
        try await self.contract.billingAccounts.exclusions.list(
            billingAccountId: self.billingAccountId,
            GoogleCloudLoggingContracts1.BillingAccounts.Exclusions.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        disabled: Bool? = nil,
        filter: String? = nil,
        name: String? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogExclusion {
        try await self.contract.billingAccounts.exclusions.create(
            billingAccountId: self.billingAccountId,
            GoogleCloudLoggingContracts1.BillingAccounts.Exclusions.Request.CreateQuery(fields: fields),
            GoogleCloudLoggingContracts1.BillingAccounts.Exclusions.Request.Create(
                createTime: createTime,
                description: description,
                disabled: disabled,
                filter: filter,
                name: name,
                updateTime: updateTime
            )
        )
    }
}
