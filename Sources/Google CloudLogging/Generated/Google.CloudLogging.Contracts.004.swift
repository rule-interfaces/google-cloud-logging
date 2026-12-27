public import Coder
import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types
public import Google_Protocol_Buffers
public import JSON

extension Google.CloudLogging.Path {
    public struct Entries: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
    }
}

extension Google.CloudLogging.Path {
    public var entries: Google.CloudLogging.Path.Entries { .init(contract: contract) }
}

extension Google.CloudLogging.Path.Entries {
    public func copy(destination: String? = nil, filter: String? = nil, name: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation {
        try await self.contract.entries.copy(GoogleCloudLoggingContracts1.Entries.Request.Copy(destination: destination, filter: filter, name: name))
    }

    public func list(
        resourceNames: [String],
        filter: String? = nil,
        orderBy: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        projectIds: [String]? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListLogEntriesResponse {
        try await self.contract.entries.list(
            GoogleCloudLoggingContracts1.Entries.Request.List(resourceNames: resourceNames, filter: filter, orderBy: orderBy, pageSize: pageSize, pageToken: pageToken, projectIds: projectIds)
        )
    }

    public func tail(
        resourceNames: [String],
        bufferWindow: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
        filter: String? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.TailLogEntriesResponse {
        try await self.contract.entries.tail(GoogleCloudLoggingContracts1.Entries.Request.Tail(resourceNames: resourceNames, bufferWindow: bufferWindow, filter: filter))
    }

    public func write(
        entries: [Google.CloudLogging.LogEntry],
        dryRun: Bool? = nil,
        labels: [String: String]? = nil,
        logName: String? = nil,
        partialSuccess: Bool? = nil,
        resource: Google.CloudLogging.MonitoredResource? = nil
    ) async throws(Google.CloudLogging.Failure) -> JSON {
        try await self.contract.entries.write(
            GoogleCloudLoggingContracts1.Entries.Request.Write(entries: entries, dryRun: dryRun, labels: labels, logName: logName, partialSuccess: partialSuccess, resource: resource)
        )
    }
}
