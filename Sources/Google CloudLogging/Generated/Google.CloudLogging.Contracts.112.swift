public import Coder
public import Google_CloudLogging_Contracts_2
public import IETF_RFC_3339

extension Google.CloudLogging.Path.Parent {
    public struct Sinks: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let parentType: String
        package let parentId: String
    }
}

extension Google.CloudLogging.Path.Parent {
    public var sinks: Google.CloudLogging.Path.Parent.Sinks { .init(contract: contract, parentType: parentType, parentId: parentId) }
}

extension Google.CloudLogging.Path.Parent.Sinks {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListSinksResponse {
        try await self.contract.sinks.list(
            parentType: self.parentType,
            parentId: self.parentId,
            GoogleCloudLoggingContracts2.Sinks.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        customWriterIdentity: String? = nil,
        uniqueWriterIdentity: Bool? = nil,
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
        outputVersionFormat: GoogleCloudLoggingContracts2.Sinks.Request.Create.OutputVersionFormat? = nil,
        resourceName: String? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        writerIdentity: String? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink {
        try await self.contract.sinks.create(
            parentType: self.parentType,
            parentId: self.parentId,
            GoogleCloudLoggingContracts2.Sinks.Request.CreateQuery(customWriterIdentity: customWriterIdentity, uniqueWriterIdentity: uniqueWriterIdentity, fields: fields),
            GoogleCloudLoggingContracts2.Sinks.Request.Create(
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
}
