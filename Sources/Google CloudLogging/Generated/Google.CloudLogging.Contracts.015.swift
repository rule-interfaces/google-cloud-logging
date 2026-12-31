public import Coder
import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types
public import Google_Protocol_Buffers
public import IETF_RFC_3339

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
    public func get(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogExclusion {
        try await self.contract.billingAccounts.exclusions.get(
            billingAccountId: self.billingAccountId,
            exclusionId: self.exclusionId,
            GoogleCloudLoggingContracts1.BillingAccounts.Exclusions.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        disabled: Bool? = nil,
        filter: String? = nil,
        name: String? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogExclusion {
        try await self.contract.billingAccounts.exclusions.update(
            billingAccountId: self.billingAccountId,
            exclusionId: self.exclusionId,
            GoogleCloudLoggingContracts1.BillingAccounts.Exclusions.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleCloudLoggingContracts1.BillingAccounts.Exclusions.Request.Update(
                createTime: createTime,
                description: description,
                disabled: disabled,
                filter: filter,
                name: name,
                updateTime: updateTime
            )
        )
    }

    public func delete() async throws(Google.CloudLogging.Failure) {
        try await self.contract.billingAccounts.exclusions.delete(billingAccountId: self.billingAccountId, exclusionId: self.exclusionId)
    }
}
