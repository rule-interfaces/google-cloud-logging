public import Coder
import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types
public import IETF_RFC_3339

extension Google.CloudLogging.Path.Organization.Location {
    public struct LogScopes: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let organizationId: String
        package let locationId: String
    }
}

extension Google.CloudLogging.Path.Organization.Location {
    public var logScopes: Google.CloudLogging.Path.Organization.Location.LogScopes { .init(contract: contract, organizationId: organizationId, locationId: locationId) }
}

extension Google.CloudLogging.Path.Organization.Location.LogScopes {
    public func list(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListLogScopesResponse {
        try await self.contract.organizations.locations.logScopes.list(
            organizationId: self.organizationId,
            locationId: self.locationId,
            GoogleCloudLoggingContracts2.Organizations.Locations.LogScopes.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        logScopeId: String? = nil,
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        name: String? = nil,
        resourceNames: [String]? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogScope {
        try await self.contract.organizations.locations.logScopes.create(
            organizationId: self.organizationId,
            locationId: self.locationId,
            GoogleCloudLoggingContracts2.Organizations.Locations.LogScopes.Request.CreateQuery(logScopeId: logScopeId, fields: fields),
            GoogleCloudLoggingContracts2.Organizations.Locations.LogScopes.Request.Create(
                createTime: createTime,
                description: description,
                name: name,
                resourceNames: resourceNames,
                updateTime: updateTime
            )
        )
    }
}
