public import Coder
public import Google_CloudLogging_Contracts_2
public import Google_Protocol_Buffers
public import IETF_RFC_3339

extension Google.CloudLogging.Path.Project.Location {
    public struct SavedQuery: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let projectId: String
        package let locationId: String
        package let savedQueryId: String
    }
}

extension Google.CloudLogging.Path.Project.Location {
    public func savedQuery(_ savedQueryId: String) -> Google.CloudLogging.Path.Project.Location.SavedQuery {
        .init(contract: contract, projectId: projectId, locationId: locationId, savedQueryId: savedQueryId)
    }
}

extension Google.CloudLogging.Path.Project.Location.SavedQuery {
    public func get(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.SavedQuery {
        try await self.contract.projects.locations.savedQueries.get(
            projectId: self.projectId,
            locationId: self.locationId,
            savedQueryId: self.savedQueryId,
            GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries.Request.GetQuery(fields: fields)
        )
    }

    public func update(
        updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil,
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        displayName: String? = nil,
        loggingQuery: Google.CloudLogging.LoggingQuery? = nil,
        name: String? = nil,
        opsAnalyticsQuery: Google.CloudLogging.OpsAnalyticsQuery? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        visibility: GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries.Request.Update.Visibility? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.SavedQuery {
        try await self.contract.projects.locations.savedQueries.update(
            projectId: self.projectId,
            locationId: self.locationId,
            savedQueryId: self.savedQueryId,
            GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries.Request.Update(
                createTime: createTime,
                description: description,
                displayName: displayName,
                loggingQuery: loggingQuery,
                name: name,
                opsAnalyticsQuery: opsAnalyticsQuery,
                updateTime: updateTime,
                visibility: visibility
            )
        )
    }

    public func delete() async throws(Google.CloudLogging.Failure) {
        try await self.contract.projects.locations.savedQueries.delete(projectId: self.projectId, locationId: self.locationId, savedQueryId: self.savedQueryId)
    }
}
