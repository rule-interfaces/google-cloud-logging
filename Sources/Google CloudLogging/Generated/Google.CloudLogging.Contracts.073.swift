import Google_CloudLogging_Contracts_2
public import Google_CloudLogging_Types

extension Google.CloudLogging.Path.Organization.Location.Bucket {
    public struct Link: Sendable {
        package let contract: GoogleCloudLoggingContracts.API
        package let organizationId: String
        package let locationId: String
        package let bucketId: String
        package let linkId: String
    }
}

extension Google.CloudLogging.Path.Organization.Location.Bucket {
    public func link(_ linkId: String) -> Google.CloudLogging.Path.Organization.Location.Bucket.Link {
        .init(contract: contract, organizationId: organizationId, locationId: locationId, bucketId: bucketId, linkId: linkId)
    }
}

extension Google.CloudLogging.Path.Organization.Location.Bucket.Link {
    public func get(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Link {
        try await self.contract.organizations.locations.buckets.links.get(
            organizationId: self.organizationId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            linkId: self.linkId,
            GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Links.Request.GetQuery(fields: fields)
        )
    }

    public func delete(fields: String? = nil) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation {
        try await self.contract.organizations.locations.buckets.links.delete(
            organizationId: self.organizationId,
            locationId: self.locationId,
            bucketId: self.bucketId,
            linkId: self.linkId,
            GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Links.Request.DeleteQuery(fields: fields)
        )
    }
}
