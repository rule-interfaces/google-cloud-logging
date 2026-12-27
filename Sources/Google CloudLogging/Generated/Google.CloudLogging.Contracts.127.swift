public import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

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
    public func get() async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink {
        try await self.contract.sinks.get(parentType: self.parentType, parentId: self.parentId, sinkId: self.sinkId)
    }

    public func replace(
        _ query: GoogleCloudLoggingContracts2.Sinks.Request.ReplaceQuery,
        _ request: GoogleCloudLoggingContracts2.Sinks.Request.Replace
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink {
        try await self.contract.sinks.replace(parentType: self.parentType, parentId: self.parentId, sinkId: self.sinkId, query, request)
    }

    public func delete() async throws(Google.CloudLogging.Failure) { try await self.contract.sinks.delete(parentType: self.parentType, parentId: self.parentId, sinkId: self.sinkId) }
}
