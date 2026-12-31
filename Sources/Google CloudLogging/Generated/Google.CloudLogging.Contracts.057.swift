public import Coder
import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types
public import Google_Protocol_Buffers

extension Google.CloudLogging.Path.Organization {
    public struct CmekSettings: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let organizationId: String
    }
}

extension Google.CloudLogging.Path.Organization {
    public var cmekSettings: Google.CloudLogging.Path.Organization.CmekSettings { .init(contract: contract, organizationId: organizationId) }
}

extension Google.CloudLogging.Path.Organization.CmekSettings {
    public func get(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.CmekSettings {
        try await self.contract.organizations.cmekSettings.get(organizationId: self.organizationId, GoogleCloudLoggingContracts2.Organizations.CmekSettings.Request.GetQuery(fields: fields))
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        kmsKeyName: String? = nil,
        kmsKeyVersionName: String? = nil,
        name: String? = nil,
        serviceAccountId: String? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.CmekSettings {
        try await self.contract.organizations.cmekSettings.update(
            organizationId: self.organizationId,
            GoogleCloudLoggingContracts2.Organizations.CmekSettings.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleCloudLoggingContracts2.Organizations.CmekSettings.Request.Update(kmsKeyName: kmsKeyName, kmsKeyVersionName: kmsKeyVersionName, name: name, serviceAccountId: serviceAccountId)
        )
    }
}
