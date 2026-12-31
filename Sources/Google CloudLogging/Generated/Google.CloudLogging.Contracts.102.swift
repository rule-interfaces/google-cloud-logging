public import Coder
import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types
public import Google_Protocol_Buffers
public import IETF_RFC_3339

extension Google.CloudLogging.Path.Project.Location {
    public struct LogScope: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let projectId: String
        package let locationId: String
        package let logScopeId: String
    }
}

extension Google.CloudLogging.Path.Project.Location {
    public func logScope(_ logScopeId: String) -> Google.CloudLogging.Path.Project.Location.LogScope {
        .init(contract: contract, projectId: projectId, locationId: locationId, logScopeId: logScopeId)
    }
}

extension Google.CloudLogging.Path.Project.Location.LogScope {
    public func get(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogScope {
        try await self.contract.projects.locations.logScopes.get(
            projectId: self.projectId,
            locationId: self.locationId,
            logScopeId: self.logScopeId,
            GoogleCloudLoggingContracts2.Projects.Locations.LogScopes.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        name: String? = nil,
        resourceNames: [String]? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogScope {
        try await self.contract.projects.locations.logScopes.update(
            projectId: self.projectId,
            locationId: self.locationId,
            logScopeId: self.logScopeId,
            GoogleCloudLoggingContracts2.Projects.Locations.LogScopes.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleCloudLoggingContracts2.Projects.Locations.LogScopes.Request.Update(createTime: createTime, description: description, name: name, resourceNames: resourceNames, updateTime: updateTime)
        )
    }

    public func delete() async throws(Google.CloudLogging.Failure) {
        try await self.contract.projects.locations.logScopes.delete(projectId: self.projectId, locationId: self.locationId, logScopeId: self.logScopeId)
    }
}
