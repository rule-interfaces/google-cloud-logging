public import Coder
import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types
public import Google_Protocol_Buffers

extension Google.CloudLogging.Path.Folder {
    public struct Settings: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let folderId: String
    }
}

extension Google.CloudLogging.Path.Folder {
    public var settings: Google.CloudLogging.Path.Folder.Settings { .init(contract: contract, folderId: folderId) }
}

extension Google.CloudLogging.Path.Folder.Settings {
    public func get(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Settings {
        try await self.contract.folders.settings.get(folderId: self.folderId, GoogleCloudLoggingContracts1.Folders.Settings.Request.GetQuery(fields: fields))
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        defaultSinkConfig: Google.CloudLogging.DefaultSinkConfig? = nil,
        disableDefaultSink: Bool? = nil,
        kmsKeyName: String? = nil,
        kmsServiceAccountId: String? = nil,
        loggingServiceAccountId: String? = nil,
        name: String? = nil,
        storageLocation: String? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Settings {
        try await self.contract.folders.settings.update(
            folderId: self.folderId,
            GoogleCloudLoggingContracts1.Folders.Settings.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleCloudLoggingContracts1.Folders.Settings.Request.Update(
                defaultSinkConfig: defaultSinkConfig,
                disableDefaultSink: disableDefaultSink,
                kmsKeyName: kmsKeyName,
                kmsServiceAccountId: kmsServiceAccountId,
                loggingServiceAccountId: loggingServiceAccountId,
                name: name,
                storageLocation: storageLocation
            )
        )
    }
}
