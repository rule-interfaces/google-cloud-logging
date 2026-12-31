public import Coder
public import Google_CloudLogging_Contracts_2
public import Google_Protocol_Buffers
public import IETF_RFC_3339

extension Google.CloudLogging.Path.Organization.Location {
    public struct SavedQuery: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let organizationId: String
        package let locationId: String
        package let savedQueryId: String
    }
}

extension Google.CloudLogging.Path.Organization.Location {
    public func savedQuery(_ savedQueryId: String) -> Google.CloudLogging.Path.Organization.Location.SavedQuery {
        .init(contract: contract, organizationId: organizationId, locationId: locationId, savedQueryId: savedQueryId)
    }
}

extension Google.CloudLogging.Path.Organization.Location.SavedQuery {
    public func get(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.SavedQuery {
        try await self.contract.organizations.locations.savedQueries.get(
            organizationId: self.organizationId,
            locationId: self.locationId,
            savedQueryId: self.savedQueryId,
            GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request.GetQuery(fields: fields)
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
        visibility: GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request.Update.Visibility? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.SavedQuery {
        try await self.contract.organizations.locations.savedQueries.update(
            organizationId: self.organizationId,
            locationId: self.locationId,
            savedQueryId: self.savedQueryId,
            GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request.UpdateQuery(updateMask: updateMask, fields: fields),
            GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request.Update(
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
        try await self.contract.organizations.locations.savedQueries.delete(organizationId: self.organizationId, locationId: self.locationId, savedQueryId: self.savedQueryId)
    }
}
