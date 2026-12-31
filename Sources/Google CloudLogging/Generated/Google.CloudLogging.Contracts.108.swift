public import Google_CloudLogging_Types

extension Google.CloudLogging.Path {
    public struct Parent: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let parentType: String
        package let parentId: String
    }
}

extension Google.CloudLogging.Path {
    public func parent(_ parentType: String, _ parentId: String) -> Google.CloudLogging.Path.Parent { .init(contract: contract, parentType: parentType, parentId: parentId) }
}
