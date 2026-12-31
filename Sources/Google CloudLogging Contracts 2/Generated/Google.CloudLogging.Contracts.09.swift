public import Coder
import Coder_Macros
public import Form
import Form_IETF_RFC_3339
public import Form_Macros
public import Google_CloudLogging_Types
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_Form
import Google_Protocol_Buffers_JSON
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

extension GoogleCloudLoggingContracts2.Organizations.Locations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Buckets: Buckets.Interface, Sendable {
        public protocol Interface {
            var links: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Links { get }
            var views: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views { get }
            func undelete(organizationId: String, locationId: String, bucketId: String, _ request: JSON) async throws(Google.CloudLogging.Failure)
            func updateAsync(
                organizationId: String,
                locationId: String,
                bucketId: String,
                _ query: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.UpdateAsyncQuery,
                _ request: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.UpdateAsync
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation
            func list(
                organizationId: String,
                locationId: String,
                _ query: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.ListQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListBucketsResponse
            func create(
                organizationId: String,
                locationId: String,
                _ query: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.CreateQuery,
                _ request: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.Create
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogBucket
            func createAsync(
                organizationId: String,
                locationId: String,
                _ query: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.CreateAsyncQuery,
                _ request: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.CreateAsync
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Operation
            func get(
                organizationId: String,
                locationId: String,
                bucketId: String,
                _ query: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.GetQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogBucket
            func update(
                organizationId: String,
                locationId: String,
                bucketId: String,
                _ query: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.UpdateQuery,
                _ request: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.Update
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogBucket
            func delete(organizationId: String, locationId: String, bucketId: String) async throws(Google.CloudLogging.Failure)
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets: HTTP.Interface {}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/organizations"
        \.organizationId
        "locations"
        \.locationId
        "buckets"
        HTTP.Query.form(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.ListQuery.self)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/organizations"
        \.organizationId
        "locations"
        \.locationId
        "buckets"
        HTTP.Query.form(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.CreateQuery.self)
        HTTP.Body.json(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.Create.self)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.CreateAsync: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/organizations"
        \.organizationId
        "locations"
        \.locationId
        "buckets:createAsync"
        HTTP.Query.form(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.CreateAsyncQuery.self)
        HTTP.Body.json(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.CreateAsync.self)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/organizations"
        \.organizationId
        "locations"
        \.locationId
        "buckets"
        \.bucketId
        HTTP.Query.form(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.GetQuery.self)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2/organizations"
        \.organizationId
        "locations"
        \.locationId
        "buckets"
        \.bucketId
        HTTP.Query.form(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.Update.self)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/organizations"
        \.organizationId
        "locations"
        \.locationId
        "buckets"
        \.bucketId
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Undelete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/organizations"
        \.organizationId
        "locations"
        \.locationId
        "buckets"
        HTTP.Segment.Value<String>(ending: ":undelete")
        HTTP.Body.json(JSON.self)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.UpdateAsync: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/organizations"
        \.organizationId
        "locations"
        \.locationId
        "buckets"
        HTTP.Segment.Value<String>(ending: ":updateAsync")
        HTTP.Query.form(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.UpdateAsyncQuery.self)
        HTTP.Body.json(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.UpdateAsync.self)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets {
    public enum Request {}
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request {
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

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("bucketId")
        public var bucketId: String?
        public var fields: String?

        public init(bucketId: String? = nil, fields: String? = nil) {
            self.bucketId = bucketId
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("analyticsEnabled")
        public var analyticsEnabled: Bool?
        @Named("cmekSettings")
        public var cmekSettings: Google.CloudLogging.CmekSettings?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("indexConfigs")
        public var indexConfigs: [Google.CloudLogging.IndexConfig]?
        @Named("lifecycleState")
        public var lifecycleState: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.Create.LifecycleState?
        public var locked: Bool?
        public var name: String?
        @Named("restrictedFields")
        public var restrictedFields: [String]?
        @Named("retentionDays")
        public var retentionDays: Int32?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            analyticsEnabled: Bool? = nil,
            cmekSettings: Google.CloudLogging.CmekSettings? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            indexConfigs: [Google.CloudLogging.IndexConfig]? = nil,
            lifecycleState: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.Create.LifecycleState? = nil,
            locked: Bool? = nil,
            name: String? = nil,
            restrictedFields: [String]? = nil,
            retentionDays: Int32? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.analyticsEnabled = analyticsEnabled
            self.cmekSettings = cmekSettings
            self.createTime = createTime
            self.description = description
            self.indexConfigs = indexConfigs
            self.lifecycleState = lifecycleState
            self.locked = locked
            self.name = name
            self.restrictedFields = restrictedFields
            self.retentionDays = retentionDays
            self.updateTime = updateTime
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateAsyncQuery: Hashable, Sendable, Form.Coded {
        @Named("bucketId")
        public var bucketId: String?
        public var fields: String?

        public init(bucketId: String? = nil, fields: String? = nil) {
            self.bucketId = bucketId
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateAsync: Hashable, Sendable, JSON.Coded {
        @Named("analyticsEnabled")
        public var analyticsEnabled: Bool?
        @Named("cmekSettings")
        public var cmekSettings: Google.CloudLogging.CmekSettings?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("indexConfigs")
        public var indexConfigs: [Google.CloudLogging.IndexConfig]?
        @Named("lifecycleState")
        public var lifecycleState: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.CreateAsync.LifecycleState?
        public var locked: Bool?
        public var name: String?
        @Named("restrictedFields")
        public var restrictedFields: [String]?
        @Named("retentionDays")
        public var retentionDays: Int32?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            analyticsEnabled: Bool? = nil,
            cmekSettings: Google.CloudLogging.CmekSettings? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            indexConfigs: [Google.CloudLogging.IndexConfig]? = nil,
            lifecycleState: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.CreateAsync.LifecycleState? = nil,
            locked: Bool? = nil,
            name: String? = nil,
            restrictedFields: [String]? = nil,
            retentionDays: Int32? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.analyticsEnabled = analyticsEnabled
            self.cmekSettings = cmekSettings
            self.createTime = createTime
            self.description = description
            self.indexConfigs = indexConfigs
            self.lifecycleState = lifecycleState
            self.locked = locked
            self.name = name
            self.restrictedFields = restrictedFields
            self.retentionDays = retentionDays
            self.updateTime = updateTime
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateQuery: Hashable, Sendable, Form.Coded {
        @Named("updateMask")
        public var updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, fields: String? = nil) {
            self.updateMask = updateMask
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("analyticsEnabled")
        public var analyticsEnabled: Bool?
        @Named("cmekSettings")
        public var cmekSettings: Google.CloudLogging.CmekSettings?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("indexConfigs")
        public var indexConfigs: [Google.CloudLogging.IndexConfig]?
        @Named("lifecycleState")
        public var lifecycleState: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.Update.LifecycleState?
        public var locked: Bool?
        public var name: String?
        @Named("restrictedFields")
        public var restrictedFields: [String]?
        @Named("retentionDays")
        public var retentionDays: Int32?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            analyticsEnabled: Bool? = nil,
            cmekSettings: Google.CloudLogging.CmekSettings? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            indexConfigs: [Google.CloudLogging.IndexConfig]? = nil,
            lifecycleState: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.Update.LifecycleState? = nil,
            locked: Bool? = nil,
            name: String? = nil,
            restrictedFields: [String]? = nil,
            retentionDays: Int32? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.analyticsEnabled = analyticsEnabled
            self.cmekSettings = cmekSettings
            self.createTime = createTime
            self.description = description
            self.indexConfigs = indexConfigs
            self.lifecycleState = lifecycleState
            self.locked = locked
            self.name = name
            self.restrictedFields = restrictedFields
            self.retentionDays = retentionDays
            self.updateTime = updateTime
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct UpdateAsyncQuery: Hashable, Sendable, Form.Coded {
        @Named("updateMask")
        public var updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?
        public var fields: String?

        public init(updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil, fields: String? = nil) {
            self.updateMask = updateMask
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateAsync: Hashable, Sendable, JSON.Coded {
        @Named("analyticsEnabled")
        public var analyticsEnabled: Bool?
        @Named("cmekSettings")
        public var cmekSettings: Google.CloudLogging.CmekSettings?
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("indexConfigs")
        public var indexConfigs: [Google.CloudLogging.IndexConfig]?
        @Named("lifecycleState")
        public var lifecycleState: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.UpdateAsync.LifecycleState?
        public var locked: Bool?
        public var name: String?
        @Named("restrictedFields")
        public var restrictedFields: [String]?
        @Named("retentionDays")
        public var retentionDays: Int32?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            analyticsEnabled: Bool? = nil,
            cmekSettings: Google.CloudLogging.CmekSettings? = nil,
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            indexConfigs: [Google.CloudLogging.IndexConfig]? = nil,
            lifecycleState: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.UpdateAsync.LifecycleState? = nil,
            locked: Bool? = nil,
            name: String? = nil,
            restrictedFields: [String]? = nil,
            retentionDays: Int32? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.analyticsEnabled = analyticsEnabled
            self.cmekSettings = cmekSettings
            self.createTime = createTime
            self.description = description
            self.indexConfigs = indexConfigs
            self.lifecycleState = lifecycleState
            self.locked = locked
            self.name = name
            self.restrictedFields = restrictedFields
            self.retentionDays = retentionDays
            self.updateTime = updateTime
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.Create.LifecycleState {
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

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.Create {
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

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.CreateAsync.LifecycleState {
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

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.CreateAsync {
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

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.Update.LifecycleState {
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

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.Update {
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

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.UpdateAsync.LifecycleState {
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

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Request.UpdateAsync {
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
