public import Coder
public import Google_CloudLogging_Contracts_2
public import Google_Protocol_Buffers
public import IETF_RFC_3339

extension Google.CloudLogging.Path.Project {
    public struct Sink: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let projectId: String
        package let sinkId: String
    }
}

extension Google.CloudLogging.Path.Project {
    public func sink(_ sinkId: String) -> Google.CloudLogging.Path.Project.Sink { .init(contract: contract, projectId: projectId, sinkId: sinkId) }
}

extension Google.CloudLogging.Path.Project.Sink {
    public func get(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink {
        try await self.contract.projects.sinks.get(projectId: self.projectId, sinkId: self.sinkId, GoogleCloudLoggingContracts2.Projects.Sinks.Request.GetQuery(fields: fields))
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
        outputVersionFormat: GoogleCloudLoggingContracts2.Projects.Sinks.Request.Replace.OutputVersionFormat? = nil,
        resourceName: String? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        writerIdentity: String? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink {
        try await self.contract.projects.sinks.replace(
            projectId: self.projectId,
            sinkId: self.sinkId,
            GoogleCloudLoggingContracts2.Projects.Sinks.Request.ReplaceQuery(
                customWriterIdentity: customWriterIdentity,
                uniqueWriterIdentity: uniqueWriterIdentity,
                updateMask: updateMask,
                fields: fields
            ),
            GoogleCloudLoggingContracts2.Projects.Sinks.Request.Replace(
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
        outputVersionFormat: GoogleCloudLoggingContracts2.Projects.Sinks.Request.Update.OutputVersionFormat? = nil,
        resourceName: String? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        writerIdentity: String? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink {
        try await self.contract.projects.sinks.update(
            projectId: self.projectId,
            sinkId: self.sinkId,
            GoogleCloudLoggingContracts2.Projects.Sinks.Request.UpdateQuery(
                customWriterIdentity: customWriterIdentity,
                uniqueWriterIdentity: uniqueWriterIdentity,
                updateMask: updateMask,
                fields: fields
            ),
            GoogleCloudLoggingContracts2.Projects.Sinks.Request.Update(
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

    public func delete() async throws(Google.CloudLogging.Failure) { try await self.contract.projects.sinks.delete(projectId: self.projectId, sinkId: self.sinkId) }
}
