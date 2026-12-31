public import Coder
import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types
public import Google_Protocol_Buffers
public import IETF_RFC_3339

extension Google.CloudLogging.Path.Organization {
    public struct Exclusion: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let organizationId: String
        package let exclusionId: String
    }
}

extension Google.CloudLogging.Path.Organization {
    public func exclusion(_ exclusionId: String) -> Google.CloudLogging.Path.Organization.Exclusion { .init(contract: contract, organizationId: organizationId, exclusionId: exclusionId) }
}

extension Google.CloudLogging.Path.Organization.Exclusion {
    public func get(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogExclusion {
        try await self.contract.organizations.exclusions.get(
            organizationId: self.organizationId,
            exclusionId: self.exclusionId,
            GoogleCloudLoggingContracts2.Organizations.Exclusions.Request.GetQuery(fields: fields)
        )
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
        try await self.contract.organizations.exclusions.update(
            organizationId: self.organizationId,
            exclusionId: self.exclusionId,
            GoogleCloudLoggingContracts2.Organizations.Exclusions.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleCloudLoggingContracts2.Organizations.Exclusions.Request.Update(
                createTime: createTime,
                description: description,
                disabled: disabled,
                filter: filter,
                name: name,
                updateTime: updateTime
            )
        )
    }

    public func delete() async throws(Google.CloudLogging.Failure) { try await self.contract.organizations.exclusions.delete(organizationId: self.organizationId, exclusionId: self.exclusionId) }
}
