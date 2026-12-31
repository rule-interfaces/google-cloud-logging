import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Parent {
    public struct Location: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let parentType: String
        package let parentId: String
        package let locationId: String
    }
}

extension Google.CloudLogging.Path.Parent {
    public func location(_ locationId: String) -> Google.CloudLogging.Path.Parent.Location { .init(contract: contract, parentType: parentType, parentId: parentId, locationId: locationId) }
}

extension Google.CloudLogging.Path.Parent.Location {
    public func get(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Location {
        try await self.contract.locations.get(
            parentType: self.parentType,
            parentId: self.parentId,
            locationId: self.locationId,
            GoogleCloudLoggingContracts1.Locations.Request.GetQuery(fields: fields)
        )
    }
}
