public import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Parent {
    public struct Exclusion: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let parentType: String
        package let parentId: String
        package let exclusionId: String
    }
}

extension Google.CloudLogging.Path.Parent {
    public func exclusion(_ exclusionId: String) -> Google.CloudLogging.Path.Parent.Exclusion { .init(contract: contract, parentType: parentType, parentId: parentId, exclusionId: exclusionId) }
}

extension Google.CloudLogging.Path.Parent.Exclusion {
    public func get() async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogExclusion {
        try await self.contract.exclusions.get(parentType: self.parentType, parentId: self.parentId, exclusionId: self.exclusionId)
    }

    public func update(
        _ query: GoogleCloudLoggingContracts1.Exclusions.Request.UpdateQuery,
        _ request: GoogleCloudLoggingContracts1.Exclusions.Request.Update
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogExclusion {
        try await self.contract.exclusions.update(parentType: self.parentType, parentId: self.parentId, exclusionId: self.exclusionId, query, request)
    }

    public func delete() async throws(Google.CloudLogging.Failure) { try await self.contract.exclusions.delete(parentType: self.parentType, parentId: self.parentId, exclusionId: self.exclusionId) }
}
