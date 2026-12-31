public import Coder
import Google_CloudLogging_Contracts_1
public import Google_CloudLogging_Types
public import IETF_RFC_3339

extension Google.CloudLogging.Path.Parent {
    public struct Exclusions: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let parentType: String
        package let parentId: String
    }
}

extension Google.CloudLogging.Path.Parent {
    public var exclusions: Google.CloudLogging.Path.Parent.Exclusions { .init(contract: contract, parentType: parentType, parentId: parentId) }
}

extension Google.CloudLogging.Path.Parent.Exclusions {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListExclusionsResponse {
        try await self.contract.exclusions.list(
            parentType: self.parentType,
            parentId: self.parentId,
            GoogleCloudLoggingContracts1.Exclusions.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        disabled: Bool? = nil,
        filter: String? = nil,
        name: String? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogExclusion {
        try await self.contract.exclusions.create(
            parentType: self.parentType,
            parentId: self.parentId,
            GoogleCloudLoggingContracts1.Exclusions.Request.CreateQuery(fields: fields),
            GoogleCloudLoggingContracts1.Exclusions.Request.Create(createTime: createTime, description: description, disabled: disabled, filter: filter, name: name, updateTime: updateTime)
        )
    }
}
