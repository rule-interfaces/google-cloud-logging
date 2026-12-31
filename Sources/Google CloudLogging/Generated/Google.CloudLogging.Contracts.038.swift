public import Coder
import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types
public import Google_Protocol_Buffers
public import IETF_RFC_3339

extension Google.CloudLogging.Path.Folder {
    public struct Exclusion: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let folderId: String
        package let exclusionId: String
    }
}

extension Google.CloudLogging.Path.Folder {
    public func exclusion(_ exclusionId: String) -> Google.CloudLogging.Path.Folder.Exclusion { .init(contract: contract, folderId: folderId, exclusionId: exclusionId) }
}

extension Google.CloudLogging.Path.Folder.Exclusion {
    public func get(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogExclusion {
        try await self.contract.folders.exclusions.get(folderId: self.folderId, exclusionId: self.exclusionId, GoogleCloudLoggingContracts1.Folders.Exclusions.Request.GetQuery(fields: fields))
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        disabled: Bool? = nil,
        filter: String? = nil,
        name: String? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogExclusion {
        try await self.contract.folders.exclusions.update(
            folderId: self.folderId,
            exclusionId: self.exclusionId,
            GoogleCloudLoggingContracts1.Folders.Exclusions.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleCloudLoggingContracts1.Folders.Exclusions.Request.Update(createTime: createTime, description: description, disabled: disabled, filter: filter, name: name, updateTime: updateTime)
        )
    }

    public func delete() async throws(Google.CloudLogging.Failure) { try await self.contract.folders.exclusions.delete(folderId: self.folderId, exclusionId: self.exclusionId) }
}
