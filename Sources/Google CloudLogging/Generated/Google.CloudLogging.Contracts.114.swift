public import Coder
import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types
public import Google_Protocol_Buffers

extension Google.CloudLogging.Path.Parent {
    public struct Settings: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let parentType: String
        package let parentId: String
    }
}

extension Google.CloudLogging.Path.Parent {
    public var settings: Google.CloudLogging.Path.Parent.Settings { .init(contract: contract, parentType: parentType, parentId: parentId) }
}

extension Google.CloudLogging.Path.Parent.Settings {
    public func get(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Settings {
        try await self.contract.settings.get(parentType: self.parentType, parentId: self.parentId, GoogleCloudLoggingContracts2.Settings.Request.GetQuery(fields: fields))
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
        try await self.contract.settings.update(
            parentType: self.parentType,
            parentId: self.parentId,
            GoogleCloudLoggingContracts2.Settings.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleCloudLoggingContracts2.Settings.Request.Update(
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
