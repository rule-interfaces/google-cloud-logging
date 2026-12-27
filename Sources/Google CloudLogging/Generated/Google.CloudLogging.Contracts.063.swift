public import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Organization {
    public struct Sinks: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let organizationId: String
    }
}

extension Google.CloudLogging.Path.Organization {
    public var sinks: Google.CloudLogging.Path.Organization.Sinks { .init(contract: contract, organizationId: organizationId) }
}

extension Google.CloudLogging.Path.Organization.Sinks {
    public func list(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListSinksResponse {
        try await self.contract.organizations.sinks.list(
            organizationId: self.organizationId,
            GoogleCloudLoggingContracts2.Organizations.Sinks.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken)
        )
    }

    public func create(
        _ query: GoogleCloudLoggingContracts2.Organizations.Sinks.Request.CreateQuery,
        _ request: GoogleCloudLoggingContracts2.Organizations.Sinks.Request.Create
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogSink {
        try await self.contract.organizations.sinks.create(organizationId: self.organizationId, query, request)
    }
}
