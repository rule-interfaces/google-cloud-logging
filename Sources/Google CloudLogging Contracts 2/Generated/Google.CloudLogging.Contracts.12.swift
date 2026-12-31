import Coder_Macros
public import Form
public import Form_Macros
public import Google_CloudLogging_Types
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON

extension GoogleCloudLoggingContracts2.Organizations.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct RecentQueries: RecentQueries.Interface, Sendable {
        public protocol Interface {
            func list(
                organizationId: String,
                locationId: String,
                _ query: GoogleCloudLoggingContracts2.Organizations.Locations.RecentQueries.Request.ListQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListRecentQueriesResponse
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.RecentQueries: HTTP.Interface {}

extension GoogleCloudLoggingContracts2.Organizations.Locations.RecentQueries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/organizations"
        \.organizationId
        "locations"
        \.locationId
        "recentQueries"
        HTTP.Query.form(GoogleCloudLoggingContracts2.Organizations.Locations.RecentQueries.Request.ListQuery.self)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.RecentQueries {
    public enum Request {}
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.RecentQueries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.filter = filter
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}
