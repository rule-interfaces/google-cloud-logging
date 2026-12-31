public import Google_CloudLogging_Types

extension Google.CloudLogging.Path {
    public struct Folder: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let folderId: String
    }
}

extension Google.CloudLogging.Path {
    public func folder(_ folderId: String) -> Google.CloudLogging.Path.Folder { .init(contract: contract, folderId: folderId) }
}
