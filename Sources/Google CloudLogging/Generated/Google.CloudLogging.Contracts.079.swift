import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Organization {
    public struct Log: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let organizationId: String
        package let logId: String
    }
}

extension Google.CloudLogging.Path.Organization {
    public func log(_ logId: String) -> Google.CloudLogging.Path.Organization.Log { .init(contract: contract, organizationId: organizationId, logId: logId) }
}

extension Google.CloudLogging.Path.Organization.Log {
    public func delete() async throws(Google.CloudLogging.Failure) { try await self.contract.organizations.logs.delete(organizationId: self.organizationId, logId: self.logId) }
}
