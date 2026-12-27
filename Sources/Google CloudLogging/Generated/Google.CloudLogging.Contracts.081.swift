public import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Organization {
    public struct Sink: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let organizationId: String
        package let sinkId: String
    }
}

extension Google.CloudLogging.Path.Organization {
    public func sink(_ sinkId: String) -> Google.CloudLogging.Path.Organization.Sink { .init(contract: contract, organizationId: organizationId, sinkId: sinkId) }
}

extension Google.CloudLogging.Path.Organization.Sink {
    public func get() async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink {
        try await self.contract.organizations.sinks.get(organizationId: self.organizationId, sinkId: self.sinkId)
    }

    public func replace(
        _ query: GoogleCloudLoggingContracts2.Organizations.Sinks.Request.ReplaceQuery,
        _ request: GoogleCloudLoggingContracts2.Organizations.Sinks.Request.Replace
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink {
        try await self.contract.organizations.sinks.replace(organizationId: self.organizationId, sinkId: self.sinkId, query, request)
    }

    public func update(
        _ query: GoogleCloudLoggingContracts2.Organizations.Sinks.Request.UpdateQuery,
        _ request: GoogleCloudLoggingContracts2.Organizations.Sinks.Request.Update
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink {
        try await self.contract.organizations.sinks.update(organizationId: self.organizationId, sinkId: self.sinkId, query, request)
    }

    public func delete() async throws(Google.CloudLogging.Failure) { try await self.contract.organizations.sinks.delete(organizationId: self.organizationId, sinkId: self.sinkId) }
}
