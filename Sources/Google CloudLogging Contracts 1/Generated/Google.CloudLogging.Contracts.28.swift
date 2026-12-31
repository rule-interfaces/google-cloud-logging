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

extension GoogleCloudLoggingContracts1.Folders {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Locations: Locations.Interface, Sendable {
        public protocol Interface {
            var buckets: GoogleCloudLoggingContracts1.Folders.Locations.Buckets { get }
            var logScopes: GoogleCloudLoggingContracts1.Folders.Locations.LogScopes { get }
            var operations: GoogleCloudLoggingContracts1.Folders.Locations.Operations { get }
            var recentQueries: GoogleCloudLoggingContracts1.Folders.Locations.RecentQueries { get }
            var savedQueries: GoogleCloudLoggingContracts1.Folders.Locations.SavedQueries { get }
            func get(
                folderId: String,
                locationId: String,
                _ query: GoogleCloudLoggingContracts1.Folders.Locations.Request.GetQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Location
            func list(
                folderId: String,
                _ query: GoogleCloudLoggingContracts1.Folders.Locations.Request.ListQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListLocationsResponse
        }
    }
}

extension GoogleCloudLoggingContracts1.Folders.Locations: HTTP.Interface {}

extension GoogleCloudLoggingContracts1.Folders.Locations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/folders"
        \.folderId
        "locations"
        \.locationId
        HTTP.Query.form(GoogleCloudLoggingContracts1.Folders.Locations.Request.GetQuery.self)
    }
}

extension GoogleCloudLoggingContracts1.Folders.Locations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/folders"
        \.folderId
        "locations"
        HTTP.Query.form(GoogleCloudLoggingContracts1.Folders.Locations.Request.ListQuery.self)
    }
}

extension GoogleCloudLoggingContracts1.Folders.Locations {
    public enum Request {}
}

extension GoogleCloudLoggingContracts1.Folders.Locations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts1.Folders.Locations.Request {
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
