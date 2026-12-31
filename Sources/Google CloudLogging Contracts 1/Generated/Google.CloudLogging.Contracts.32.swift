public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_CloudLogging_Types
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension GoogleCloudLoggingContracts1.Locations.Buckets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Links: Links.Interface, Sendable {
        public protocol Interface {
            func list(
                parentType: String,
                parentId: String,
                locationId: String,
                bucketId: String,
                _ query: GoogleCloudLoggingContracts1.Locations.Buckets.Links.Request.ListQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListLinksResponse
            func create(
                parentType: String,
                parentId: String,
                locationId: String,
                bucketId: String,
                _ query: GoogleCloudLoggingContracts1.Locations.Buckets.Links.Request.CreateQuery,
                _ request: GoogleCloudLoggingContracts1.Locations.Buckets.Links.Request.Create
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation
            func get(
                parentType: String,
                parentId: String,
                locationId: String,
                bucketId: String,
                linkId: String,
                _ query: GoogleCloudLoggingContracts1.Locations.Buckets.Links.Request.GetQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Link
            func delete(
                parentType: String,
                parentId: String,
                locationId: String,
                bucketId: String,
                linkId: String,
                _ query: GoogleCloudLoggingContracts1.Locations.Buckets.Links.Request.DeleteQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation
        }
    }
}

extension GoogleCloudLoggingContracts1.Locations.Buckets.Links: HTTP.Interface {}

extension GoogleCloudLoggingContracts1.Locations.Buckets.Links.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "v2/billingAccounts/{}/locations/{}/buckets/{}/links",
            "v2/folders/{}/locations/{}/buckets/{}/links",
            "v2/organizations/{}/locations/{}/buckets/{}/links",
            "v2/projects/{}/locations/{}/buckets/{}/links"
        )
        "v2"
        \.parentType
        \.parentId
        "locations"
        \.locationId
        "buckets"
        \.bucketId
        "links"
        HTTP.Query.form(GoogleCloudLoggingContracts1.Locations.Buckets.Links.Request.ListQuery.self)
    }
}

extension GoogleCloudLoggingContracts1.Locations.Buckets.Links.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        HTTP.Segments.Except(
            "v2/billingAccounts/{}/locations/{}/buckets/{}/links",
            "v2/folders/{}/locations/{}/buckets/{}/links",
            "v2/organizations/{}/locations/{}/buckets/{}/links",
            "v2/projects/{}/locations/{}/buckets/{}/links"
        )
        "v2"
        \.parentType
        \.parentId
        "locations"
        \.locationId
        "buckets"
        \.bucketId
        "links"
        HTTP.Query.form(GoogleCloudLoggingContracts1.Locations.Buckets.Links.Request.CreateQuery.self)
        HTTP.Body.json(GoogleCloudLoggingContracts1.Locations.Buckets.Links.Request.Create.self)
    }
}

extension GoogleCloudLoggingContracts1.Locations.Buckets.Links.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except(
            "v2/billingAccounts/{}/locations/{}/buckets/{}/links/{}",
            "v2/folders/{}/locations/{}/buckets/{}/links/{}",
            "v2/organizations/{}/locations/{}/buckets/{}/links/{}",
            "v2/projects/{}/locations/{}/buckets/{}/links/{}"
        )
        "v2"
        \.parentType
        \.parentId
        "locations"
        \.locationId
        "buckets"
        \.bucketId
        "links"
        \.linkId
        HTTP.Query.form(GoogleCloudLoggingContracts1.Locations.Buckets.Links.Request.GetQuery.self)
    }
}

extension GoogleCloudLoggingContracts1.Locations.Buckets.Links.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        HTTP.Segments.Except(
            "v2/billingAccounts/{}/locations/{}/buckets/{}/links/{}",
            "v2/folders/{}/locations/{}/buckets/{}/links/{}",
            "v2/organizations/{}/locations/{}/buckets/{}/links/{}",
            "v2/projects/{}/locations/{}/buckets/{}/links/{}"
        )
        "v2"
        \.parentType
        \.parentId
        "locations"
        \.locationId
        "buckets"
        \.bucketId
        "links"
        \.linkId
        HTTP.Query.form(GoogleCloudLoggingContracts1.Locations.Buckets.Links.Request.DeleteQuery.self)
    }
}

extension GoogleCloudLoggingContracts1.Locations.Buckets.Links {
    public enum Request {}
}

extension GoogleCloudLoggingContracts1.Locations.Buckets.Links.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        @Named("pageSize")
        public var pageSize: Int32?
        @Named("pageToken")
        public var pageToken: String?
        public var fields: String?

        public init(pageSize: Int32? = nil, pageToken: String? = nil, fields: String? = nil) {
            self.pageSize = pageSize
            self.pageToken = pageToken
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts1.Locations.Buckets.Links.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("linkId")
        public var linkId: String?
        public var fields: String?

        public init(linkId: String? = nil, fields: String? = nil) {
            self.linkId = linkId
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts1.Locations.Buckets.Links.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("bigqueryDataset")
        public var bigqueryDataset: Google.CloudLogging.BigQueryDataset?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("lifecycleState")
        public var lifecycleState: GoogleCloudLoggingContracts1.Locations.Buckets.Links.Request.Create.LifecycleState?
        public var name: String?

        public init(
            bigqueryDataset: Google.CloudLogging.BigQueryDataset? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            lifecycleState: GoogleCloudLoggingContracts1.Locations.Buckets.Links.Request.Create.LifecycleState? = nil,
            name: String? = nil
        ) {
            self.bigqueryDataset = bigqueryDataset
            self.createTime = createTime
            self.description = description
            self.lifecycleState = lifecycleState
            self.name = name
        }
    }
}

extension GoogleCloudLoggingContracts1.Locations.Buckets.Links.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts1.Locations.Buckets.Links.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct DeleteQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts1.Locations.Buckets.Links.Request.Create.LifecycleState {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LIFECYCLE_STATE_UNSPECIFIED": .lifecycleStateUnspecified
            case "ACTIVE": .active
            case "DELETE_REQUESTED": .deleteRequested
            case "UPDATING": .updating
            case "CREATING": .creating
            case "FAILED": .failed
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .lifecycleStateUnspecified: "LIFECYCLE_STATE_UNSPECIFIED"
        case .active: "ACTIVE"
        case .deleteRequested: "DELETE_REQUESTED"
        case .updating: "UPDATING"
        case .creating: "CREATING"
        case .failed: "FAILED"
        case .other(let value): value
        }
    }
}

extension GoogleCloudLoggingContracts1.Locations.Buckets.Links.Request.Create {
    public enum LifecycleState: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case lifecycleStateUnspecified
        case active
        case deleteRequested
        case updating
        case creating
        case failed
        case other(String)
    }
}
