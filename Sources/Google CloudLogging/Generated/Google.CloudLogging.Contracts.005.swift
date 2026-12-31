import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path {
    public struct MonitoredResourceDescriptors: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
    }
}

extension Google.CloudLogging.Path {
    public var monitoredResourceDescriptors: Google.CloudLogging.Path.MonitoredResourceDescriptors { .init(contract: contract) }
}

extension Google.CloudLogging.Path.MonitoredResourceDescriptors {
    public func list(
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListMonitoredResourceDescriptorsResponse {
        try await self.contract.monitoredResourceDescriptors.list(GoogleCloudLoggingContracts2.MonitoredResourceDescriptors.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields))
    }
}
