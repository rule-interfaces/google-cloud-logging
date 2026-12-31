import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Parent {
    public struct Logs: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let parentType: String
        package let parentId: String
    }
}

extension Google.CloudLogging.Path.Parent {
    public var logs: Google.CloudLogging.Path.Parent.Logs { .init(contract: contract, parentType: parentType, parentId: parentId) }
}

extension Google.CloudLogging.Path.Parent.Logs {
    public func list(
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        resourceNames: [String]? = nil,
        fields: String? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListLogsResponse {
        try await self.contract.logs.list(
            parentType: self.parentType,
            parentId: self.parentId,
            GoogleCloudLoggingContracts2.Logs.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, resourceNames: resourceNames, fields: fields)
        )
    }
}
