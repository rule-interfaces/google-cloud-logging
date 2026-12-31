import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Organization.Location.Bucket.View {
    public struct Logs: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let organizationId: String
        package let locationId: String
        package let bucketId: String
        package let viewId: String
    }
}

extension Google.CloudLogging.Path.Organization.Location.Bucket.View {
    public var logs: Google.CloudLogging.Path.Organization.Location.Bucket.View.Logs {
        .init(contract: contract, organizationId: organizationId, locationId: locationId, bucketId: bucketId, viewId: viewId)
    }
}

extension Google.CloudLogging.Path.Organization.Location.Bucket.View.Logs {
    public func list(
        pageSize: Int32? = nil,
        pageToken: String? = nil,
        resourceNames: [String]? = nil,
        fields: String? = nil
    ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListLogsResponse {
        try await self.contract.organizations.locations.buckets.views.logs.list(
            organizationId: self.organizationId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            viewId: self.viewId,
            GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Logs.Request.ListQuery(pageSize: pageSize, pageToken: pageToken, resourceNames: resourceNames, fields: fields)
        )
    }
}
