import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types
public import JSON

extension Google.CloudLogging.Path.Organization.Location {
    public struct Operation: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let organizationId: String
        package let locationId: String
        package let operationId: String
    }
}

extension Google.CloudLogging.Path.Organization.Location {
    public func operation(_ operationId: String) -> Google.CloudLogging.Path.Organization.Location.Operation {
        .init(contract: contract, organizationId: organizationId, locationId: locationId, operationId: operationId)
    }
}

extension Google.CloudLogging.Path.Organization.Location.Operation {
    public func cancel(_ request: JSON) async throws(Google.CloudLogging.Failure) {
        try await self.contract.organizations.locations.operations.cancel(organizationId: self.organizationId, locationId: self.locationId, operationId: self.operationId, request)
    }

    public func get(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation {
        try await self.contract.organizations.locations.operations.get(
            organizationId: self.organizationId,
            locationId: self.locationId,
            operationId: self.operationId,
            GoogleCloudLoggingContracts2.Organizations.Locations.Operations.Request.GetQuery(fields: fields)
        )
    }
}
