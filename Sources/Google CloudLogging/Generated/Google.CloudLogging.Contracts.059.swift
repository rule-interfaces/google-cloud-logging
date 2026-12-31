public import Coder
import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types
public import IETF_RFC_3339

extension Google.CloudLogging.Path.Organization {
    public struct Exclusions: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let organizationId: String
    }
}

extension Google.CloudLogging.Path.Organization {
    public var exclusions: Google.CloudLogging.Path.Organization.Exclusions { .init(contract: contract, organizationId: organizationId) }
}

extension Google.CloudLogging.Path.Organization.Exclusions {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListExclusionsResponse {
        try await self.contract.organizations.exclusions.list(
            organizationId: self.organizationId,
            GoogleCloudLoggingContracts2.Organizations.Exclusions.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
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
        try await self.contract.organizations.exclusions.create(
            organizationId: self.organizationId,
            GoogleCloudLoggingContracts2.Organizations.Exclusions.Request.CreateQuery(fields: fields),
            GoogleCloudLoggingContracts2.Organizations.Exclusions.Request.Create(
                createTime: createTime,
                description: description,
                disabled: disabled,
                filter: filter,
                name: name,
                updateTime: updateTime
            )
        )
    }
}
