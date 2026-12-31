public import Coder
import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types
public import Google_Protocol_Buffers
public import IETF_RFC_3339

extension Google.CloudLogging.Path.Project {
    public struct Exclusion: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let projectId: String
        package let exclusionId: String
    }
}

extension Google.CloudLogging.Path.Project {
    public func exclusion(_ exclusionId: String) -> Google.CloudLogging.Path.Project.Exclusion { .init(contract: contract, projectId: projectId, exclusionId: exclusionId) }
}

extension Google.CloudLogging.Path.Project.Exclusion {
    public func get(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogExclusion {
        try await self.contract.projects.exclusions.get(projectId: self.projectId, exclusionId: self.exclusionId, GoogleCloudLoggingContracts2.Projects.Exclusions.Request.GetQuery(fields: fields))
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
        try await self.contract.projects.exclusions.update(
            projectId: self.projectId,
            exclusionId: self.exclusionId,
            GoogleCloudLoggingContracts2.Projects.Exclusions.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleCloudLoggingContracts2.Projects.Exclusions.Request.Update(createTime: createTime, description: description, disabled: disabled, filter: filter, name: name, updateTime: updateTime)
        )
    }

    public func delete() async throws(Google.CloudLogging.Failure) { try await self.contract.projects.exclusions.delete(projectId: self.projectId, exclusionId: self.exclusionId) }
}
