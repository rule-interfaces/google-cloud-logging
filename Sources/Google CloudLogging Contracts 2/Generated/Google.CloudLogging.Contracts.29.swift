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

extension GoogleCloudLoggingContracts2.Projects {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Locations: Locations.Interface, Sendable {
        public protocol Interface {
            var buckets: GoogleCloudLoggingContracts2.Projects.Locations.Buckets { get }
            var logScopes: GoogleCloudLoggingContracts2.Projects.Locations.LogScopes { get }
            var operations: GoogleCloudLoggingContracts2.Projects.Locations.Operations { get }
            var recentQueries: GoogleCloudLoggingContracts2.Projects.Locations.RecentQueries { get }
            var savedQueries: GoogleCloudLoggingContracts2.Projects.Locations.SavedQueries { get }
            func get(
                projectId: String,
                locationId: String,
                _ query: GoogleCloudLoggingContracts2.Projects.Locations.Request.GetQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Location
            func list(
                projectId: String,
                _ query: GoogleCloudLoggingContracts2.Projects.Locations.Request.ListQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListLocationsResponse
        }
    }
}

extension GoogleCloudLoggingContracts2.Projects.Locations: HTTP.Interface {}

extension GoogleCloudLoggingContracts2.Projects.Locations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/projects"
        \.projectId
        "locations"
        \.locationId
        HTTP.Query.form(GoogleCloudLoggingContracts2.Projects.Locations.Request.GetQuery.self)
    }
}

extension GoogleCloudLoggingContracts2.Projects.Locations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/projects"
        \.projectId
        "locations"
        HTTP.Query.form(GoogleCloudLoggingContracts2.Projects.Locations.Request.ListQuery.self)
    }
}

extension GoogleCloudLoggingContracts2.Projects.Locations {
    public enum Request {}
}

extension GoogleCloudLoggingContracts2.Projects.Locations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts2.Projects.Locations.Request {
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
