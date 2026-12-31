public import Coder
import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types
public import Google_Protocol_Buffers

extension Google.CloudLogging.Path.Parent {
    public struct CmekSettings: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let parentType: String
        package let parentId: String
    }
}

extension Google.CloudLogging.Path.Parent {
    public var cmekSettings: Google.CloudLogging.Path.Parent.CmekSettings { .init(contract: contract, parentType: parentType, parentId: parentId) }
}

extension Google.CloudLogging.Path.Parent.CmekSettings {
    public func get(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.CmekSettings {
        try await self.contract.cmekSettings.get(parentType: self.parentType, parentId: self.parentId, GoogleCloudLoggingContracts2.CmekSettings.Request.GetQuery(fields: fields))
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        kmsKeyName: String? = nil,
        kmsKeyVersionName: String? = nil,
        name: String? = nil,
        serviceAccountId: String? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.CmekSettings {
        try await self.contract.cmekSettings.update(
            parentType: self.parentType,
            parentId: self.parentId,
            GoogleCloudLoggingContracts2.CmekSettings.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleCloudLoggingContracts2.CmekSettings.Request.Update(kmsKeyName: kmsKeyName, kmsKeyVersionName: kmsKeyVersionName, name: name, serviceAccountId: serviceAccountId)
        )
    }
}
