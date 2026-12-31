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

extension GoogleCloudLoggingContracts2.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Locations: Locations.Interface, Sendable {
        public protocol Interface {
            var buckets: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets { get }
            var logScopes: GoogleCloudLoggingContracts2.Organizations.Locations.LogScopes { get }
            var operations: GoogleCloudLoggingContracts2.Organizations.Locations.Operations { get }
            var recentQueries: GoogleCloudLoggingContracts2.Organizations.Locations.RecentQueries { get }
            var savedQueries: GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries { get }
            func get(
                organizationId: String,
                locationId: String,
                _ query: GoogleCloudLoggingContracts2.Organizations.Locations.Request.GetQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Location
            func list(
                organizationId: String,
                _ query: GoogleCloudLoggingContracts2.Organizations.Locations.Request.ListQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListLocationsResponse
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations: HTTP.Interface {}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/organizations"
        \.organizationId
        "locations"
        \.locationId
        HTTP.Query.form(GoogleCloudLoggingContracts2.Organizations.Locations.Request.GetQuery.self)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/organizations"
        \.organizationId
        "locations"
        HTTP.Query.form(GoogleCloudLoggingContracts2.Organizations.Locations.Request.ListQuery.self)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations {
    public enum Request {}
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("extraLocationTypes")
        public var extraLocationTypes: [String]?
        public var filter: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(extraLocationTypes: [String]? = nil, filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.extraLocationTypes = extraLocationTypes
            self.filter = filter
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}
