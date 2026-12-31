public import Coder
public import Google_CloudLogging_Contracts_2
public import IETF_RFC_3339

extension Google.CloudLogging.Path.Project.Location {
    public struct SavedQueries: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let projectId: String
        package let locationId: String
    }
}

extension Google.CloudLogging.Path.Project.Location {
    public var savedQueries: Google.CloudLogging.Path.Project.Location.SavedQueries { .init(contract: contract, projectId: projectId, locationId: locationId) }
}

extension Google.CloudLogging.Path.Project.Location.SavedQueries {
    public func list(
        filter: String? = nil,
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        fields: String? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListSavedQueriesResponse {
        try await self.contract.projects.locations.savedQueries.list(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries.Request.ListQuery(filter: filter, pageSize: pageSize, pageToken: pageToken, fields: fields)
        )
    }

    public func create(
        savedQueryId: String? = nil,
        fields: String? = nil,
        createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        description: String? = nil,
        displayName: String? = nil,
        loggingQuery: Google.CloudLogging.LoggingQuery? = nil,
        name: String? = nil,
        opsAnalyticsQuery: Google.CloudLogging.OpsAnalyticsQuery? = nil,
        updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
        visibility: GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries.Request.Create.Visibility? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.SavedQuery {
        try await self.contract.projects.locations.savedQueries.create(
            projectId: self.projectId,
            locationId: self.locationId,
            GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries.Request.CreateQuery(savedQueryId: savedQueryId, fields: fields),
            GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries.Request.Create(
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
}
