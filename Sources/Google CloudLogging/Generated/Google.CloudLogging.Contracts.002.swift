public import Google_CloudLogging_Types

extension Google.CloudLogging {
    public struct Path: Sendable {
        package let contract: GoogleCloudLoggingContracts.API

        public init(_ api: GoogleCloudLoggingContracts.API) { contract = api }
    }
}

extension Google.CloudLogging.Path {
    public struct BillingAccounts: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
    }
}

extension Google.CloudLogging.Path {
    public var billingAccounts: Google.CloudLogging.Path.BillingAccounts { .init(contract: contract) }
}
