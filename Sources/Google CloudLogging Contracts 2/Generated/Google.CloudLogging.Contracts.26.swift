import Coder_Macros
public import Form
public import Form_Macros
public import Google_CloudLogging_Types
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON

extension GoogleCloudLoggingContracts2.Projects.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Operations: Operations.Interface, Sendable {
        public protocol Interface {
            func cancel(projectId: String, locationId: String, operationId: String, _ request: JSON) async throws(Google.CloudLogging.Failure)
            func get(
                projectId: String,
                locationId: String,
                operationId: String,
                _ query: GoogleCloudLoggingContracts2.Projects.Locations.Operations.Request.GetQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation
            func list(
                projectId: String,
                locationId: String,
                _ query: GoogleCloudLoggingContracts2.Projects.Locations.Operations.Request.ListQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListOperationsResponse
        }
    }
}

extension GoogleCloudLoggingContracts2.Projects.Locations.Operations: HTTP.Interface {}

extension GoogleCloudLoggingContracts2.Projects.Locations.Operations.Cancel: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/projects"
        \.projectId
        "locations"
        \.locationId
        "operations"
        HTTP.Segment.Value<String>(ending: ":cancel")
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleCloudLoggingContracts2.Projects.Locations.Operations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/projects"
        \.projectId
        "locations"
        \.locationId
        "operations"
        \.operationId
        HTTP.Query.form(GoogleCloudLoggingContracts2.Projects.Locations.Operations.Request.GetQuery.self)
    }
}

extension GoogleCloudLoggingContracts2.Projects.Locations.Operations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/projects"
        \.projectId
        "locations"
        \.locationId
        "operations"
        HTTP.Query.form(GoogleCloudLoggingContracts2.Projects.Locations.Operations.Request.ListQuery.self)
    }
}

extension GoogleCloudLoggingContracts2.Projects.Locations.Operations {
    public enum Request {}
}

extension GoogleCloudLoggingContracts2.Projects.Locations.Operations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts2.Projects.Locations.Operations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var filter: String?
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        @Named("returnPartialSuccess")
        public var returnPartialSuccess: Bool?
        public var fields: String?

        public init(filter: String? = nil, pageSize: Int32? = nil, pageToken: String? = nil, returnPartialSuccess: Bool? = nil, fields: String? = nil) {
            self.filter = filter
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.returnPartialSuccess = returnPartialSuccess
            self.fields = fields
        }
    }
}
