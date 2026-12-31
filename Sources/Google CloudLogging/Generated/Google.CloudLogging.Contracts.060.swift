import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Organization {
    public struct Locations: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let organizationId: String
    }
}

extension Google.CloudLogging.Path.Organization {
    public var locations: Google.CloudLogging.Path.Organization.Locations { .init(contract: contract, organizationId: organizationId) }
}

extension Google.CloudLogging.Path.Organization.Locations {
    public func list(
        extraLocationTypes: [String]? = nil,
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListLocationsResponse {
        try await self.contract.organizations.locations.list(
            organizationId: self.organizationId,
            GoogleCloudLoggingContracts2.Organizations.Locations.Request.ListQuery(extraLocationTypes: extraLocationTypes, filter: filter, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }
}
