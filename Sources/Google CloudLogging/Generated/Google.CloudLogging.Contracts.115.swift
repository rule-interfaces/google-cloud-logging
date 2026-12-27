public import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Parent {
    public struct Settings: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let parentType: String
        package let parentId: String
    }
}

extension Google.CloudLogging.Path.Parent {
    public var settings: Google.CloudLogging.Path.Parent.Settings { .init(contract: contract, parentType: parentType, parentId: parentId) }
}

extension Google.CloudLogging.Path.Parent.Settings {
    public func get() async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Settings { try await self.contract.settings.get(parentType: self.parentType, parentId: self.parentId) }

    public func update(
        _ query: GoogleCloudLoggingContracts2.Settings.Request.UpdateQuery,
        _ request: GoogleCloudLoggingContracts2.Settings.Request.Update
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Settings {
        try await self.contract.settings.update(parentType: self.parentType, parentId: self.parentId, query, request)
    }
}
