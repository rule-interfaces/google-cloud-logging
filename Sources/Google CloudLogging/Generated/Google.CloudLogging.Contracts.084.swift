public import Coder
import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types
public import IETF_RFC_3339

extension Google.CloudLogging.Path.Project {
    public struct Exclusions: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let projectId: String
    }
}

extension Google.CloudLogging.Path.Project {
    public var exclusions: Google.CloudLogging.Path.Project.Exclusions { .init(contract: contract, projectId: projectId) }
}

extension Google.CloudLogging.Path.Project.Exclusions {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListExclusionsResponse {
        try await self.contract.projects.exclusions.list(
            projectId: self.projectId,
            GoogleCloudLoggingContracts2.Projects.Exclusions.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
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
        try await self.contract.projects.exclusions.create(
            projectId: self.projectId,
            GoogleCloudLoggingContracts2.Projects.Exclusions.Request.CreateQuery(fields: fields),
            GoogleCloudLoggingContracts2.Projects.Exclusions.Request.Create(createTime: createTime, description: description, disabled: disabled, filter: filter, name: name, updateTime: updateTime)
        )
    }
}
