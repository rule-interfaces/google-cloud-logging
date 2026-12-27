public import Google_CloudLogging_Types

extension Google.CloudLogging {
    public struct Path: Sendable {
        package let contract: GoogleCloudLoggingContracts.API

        public init(_ api: GoogleCloudLoggingContracts.API) { contract = api }
    }
}
