import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Parent.Location {
    public struct Operations: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let parentType: String
        package let parentId: String
        package let locationId: String
    }
}

extension Google.CloudLogging.Path.Parent.Location {
    public var operations: Google.CloudLogging.Path.Parent.Location.Operations { .init(contract: contract, parentType: parentType, parentId: parentId, locationId: locationId) }
}

extension Google.CloudLogging.Path.Parent.Location.Operations {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        returnPartialSuccess: Bool? = nil,
        fields: String? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListOperationsResponse {
        try await self.contract.locations.operations.list(
            parentType: self.parentType,
            parentId: self.parentId,
            locationId: self.locationId,
            GoogleCloudLoggingContracts1.Locations.Operations.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, returnPartialSuccess: returnPartialSuccess, fields: fields)
        )
    }
}
