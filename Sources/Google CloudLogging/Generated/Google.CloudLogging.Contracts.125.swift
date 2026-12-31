import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Parent {
    public struct Log: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let parentType: String
        package let parentId: String
        package let logId: String
    }
}

extension Google.CloudLogging.Path.Parent {
    public func log(_ logId: String) -> Google.CloudLogging.Path.Parent.Log { .init(contract: contract, parentType: parentType, parentId: parentId, logId: logId) }
}

extension Google.CloudLogging.Path.Parent.Log {
    public func delete() async throws(Google.CloudLogging.Failure) { try await self.contract.logs.delete(parentType: self.parentType, parentId: self.parentId, logId: self.logId) }
}
