public import Coder
import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types
public import Google_Protocol_Buffers

extension Google.CloudLogging.Path.Organization {
    public struct Settings: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let organizationId: String
    }
}

extension Google.CloudLogging.Path.Organization {
    public var settings: Google.CloudLogging.Path.Organization.Settings { .init(contract: contract, organizationId: organizationId) }
}

extension Google.CloudLogging.Path.Organization.Settings {
    public func get(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Settings {
        try await self.contract.organizations.settings.get(organizationId: self.organizationId, GoogleCloudLoggingContracts2.Organizations.Settings.Request.GetQuery(fields: fields))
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
        try await self.contract.organizations.settings.update(
            organizationId: self.organizationId,
            GoogleCloudLoggingContracts2.Organizations.Settings.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleCloudLoggingContracts2.Organizations.Settings.Request.Update(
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
