public import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Parent {
    public struct CmekSettings: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let parentType: String
        package let parentId: String
    }
}

extension Google.CloudLogging.Path.Parent {
    public var cmekSettings: Google.CloudLogging.Path.Parent.CmekSettings { .init(contract: contract, parentType: parentType, parentId: parentId) }
}

extension Google.CloudLogging.Path.Parent.CmekSettings {
    public func get() async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.CmekSettings { try await self.contract.cmekSettings.get(parentType: self.parentType, parentId: self.parentId) }

    public func update(
        _ query: GoogleCloudLoggingContracts2.CmekSettings.Request.UpdateQuery,
        _ request: GoogleCloudLoggingContracts2.CmekSettings.Request.Update
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.CmekSettings {
        try await self.contract.cmekSettings.update(parentType: self.parentType, parentId: self.parentId, query, request)
    }
}
