public import Coder
public import Google_CloudLogging_Contracts_1
public import Google_Protocol_Buffers
public import IETF_RFC_3339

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
    public func get(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink {
        try await self.contract.billingAccounts.sinks.get(
            billingAccountId: self.billingAccountId,
            sinkId: self.sinkId,
            GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.GetQuery(fields: fields)
        )
    }

    public func replace(
        customWriterIdentity: String? = nil,
        uniqueWriterIdentity: Bool? = nil,
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        bigqueryOptions: Google.CloudLogging.BigQueryOptions? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        destination: String? = nil,
        disabled: Bool? = nil,
        exclusions: [Google.CloudLogging.LogExclusion]? = nil,
        filter: String? = nil,
        includeChildren: Bool? = nil,
        interceptChildren: Bool? = nil,
        name: String? = nil,
        outputVersionFormat: GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.Replace.OutputVersionFormat? = nil,
        resourceName: String? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        writerIdentity: String? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink {
        try await self.contract.billingAccounts.sinks.replace(
            billingAccountId: self.billingAccountId,
            sinkId: self.sinkId,
            GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.ReplaceQuery(
                customWriterIdentity: customWriterIdentity,
                uniqueWriterIdentity: uniqueWriterIdentity,
                updateMask: updateMask,
                fields: fields
            ),
            GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.Replace(
                bigqueryOptions: bigqueryOptions,
                createTime: createTime,
                description: description,
                destination: destination,
                disabled: disabled,
                exclusions: exclusions,
                filter: filter,
                includeChildren: includeChildren,
                interceptChildren: interceptChildren,
                name: name,
                outputVersionFormat: outputVersionFormat,
                resourceName: resourceName,
                updateTime: updateTime,
                writerIdentity: writerIdentity
            )
        )
    }

    public func update(
        customWriterIdentity: String? = nil,
        uniqueWriterIdentity: Bool? = nil,
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        bigqueryOptions: Google.CloudLogging.BigQueryOptions? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        destination: String? = nil,
        disabled: Bool? = nil,
        exclusions: [Google.CloudLogging.LogExclusion]? = nil,
        filter: String? = nil,
        includeChildren: Bool? = nil,
        interceptChildren: Bool? = nil,
        name: String? = nil,
        outputVersionFormat: GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.Update.OutputVersionFormat? = nil,
        resourceName: String? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        writerIdentity: String? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink {
        try await self.contract.billingAccounts.sinks.update(
            billingAccountId: self.billingAccountId,
            sinkId: self.sinkId,
            GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.UpdateQuery(
                customWriterIdentity: customWriterIdentity,
                uniqueWriterIdentity: uniqueWriterIdentity,
                updateMask: updateMask,
                fields: fields
            ),
            GoogleCloudLoggingContracts1.BillingAccounts.Sinks.Request.Update(
                bigqueryOptions: bigqueryOptions,
                createTime: createTime,
                description: description,
                destination: destination,
                disabled: disabled,
                exclusions: exclusions,
                filter: filter,
                includeChildren: includeChildren,
                interceptChildren: interceptChildren,
                name: name,
                outputVersionFormat: outputVersionFormat,
                resourceName: resourceName,
                updateTime: updateTime,
                writerIdentity: writerIdentity
            )
        )
    }

    public func delete() async throws(Google.CloudLogging.Failure) { try await self.contract.billingAccounts.sinks.delete(billingAccountId: self.billingAccountId, sinkId: self.sinkId) }
}
