public import Coder
public import Google_CloudLogging_Contracts_2
public import Google_Protocol_Buffers
public import IETF_RFC_3339

extension Google.CloudLogging.Path.Parent {
    public struct Sink: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let parentType: String
        package let parentId: String
        package let sinkId: String
    }
}

extension Google.CloudLogging.Path.Parent {
    public func sink(_ sinkId: String) -> Google.CloudLogging.Path.Parent.Sink { .init(contract: contract, parentType: parentType, parentId: parentId, sinkId: sinkId) }
}

extension Google.CloudLogging.Path.Parent.Sink {
    public func get(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink {
        try await self.contract.sinks.get(parentType: self.parentType, parentId: self.parentId, sinkId: self.sinkId, GoogleCloudLoggingContracts2.Sinks.Request.GetQuery(fields: fields))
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
        outputVersionFormat: GoogleCloudLoggingContracts2.Sinks.Request.Replace.OutputVersionFormat? = nil,
        resourceName: String? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        writerIdentity: String? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink {
        try await self.contract.sinks.replace(
            parentType: self.parentType,
            parentId: self.parentId,
            sinkId: self.sinkId,
            GoogleCloudLoggingContracts2.Sinks.Request.ReplaceQuery(customWriterIdentity: customWriterIdentity, uniqueWriterIdentity: uniqueWriterIdentity, updateMask: updateMask, fields: fields),
            GoogleCloudLoggingContracts2.Sinks.Request.Replace(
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

    public func delete() async throws(Google.CloudLogging.Failure) { try await self.contract.sinks.delete(parentType: self.parentType, parentId: self.parentId, sinkId: self.sinkId) }
}
