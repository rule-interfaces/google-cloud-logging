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
    public struct SavedQueries: SavedQueries.Interface, Sendable {
        public protocol Interface {
            func list(
                organizationId: String,
                locationId: String,
                _ query: GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request.ListQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListSavedQueriesResponse
            func create(
                organizationId: String,
                locationId: String,
                _ query: GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request.CreateQuery,
                _ request: GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request.Create
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.SavedQuery
            func get(
                organizationId: String,
                locationId: String,
                savedQueryId: String,
                _ query: GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request.GetQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.SavedQuery
            func update(
                organizationId: String,
                locationId: String,
                savedQueryId: String,
                _ query: GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request.UpdateQuery,
                _ request: GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request.Update
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.SavedQuery
            func delete(organizationId: String, locationId: String, savedQueryId: String) async throws(Google.CloudLogging.Failure)
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries: HTTP.Interface {}

extension GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/organizations"
        \.organizationId
        "locations"
        \.locationId
        "savedQueries"
        HTTP.Query.form(GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request.ListQuery.self)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/organizations"
        \.organizationId
        "locations"
        \.locationId
        "savedQueries"
        HTTP.Query.form(GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request.CreateQuery.self)
        HTTP.Body.json(GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request.Create.self)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/organizations"
        \.organizationId
        "locations"
        \.locationId
        "savedQueries"
        \.savedQueryId
        HTTP.Query.form(GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request.GetQuery.self)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2/organizations"
        \.organizationId
        "locations"
        \.locationId
        "savedQueries"
        \.savedQueryId
        HTTP.Query.form(GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request.Update.self)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/organizations"
        \.organizationId
        "locations"
        \.locationId
        "savedQueries"
        \.savedQueryId
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries {
    public enum Request {}
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request {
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

extension GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("savedQueryId")
        public var savedQueryId: String?
        public var fields: String?

        public init(savedQueryId: String? = nil, fields: String? = nil) {
            self.savedQueryId = savedQueryId
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        @Named("loggingQuery")
        public var loggingQuery: Google.CloudLogging.LoggingQuery?
        public var name: String?
        @Named("opsAnalyticsQuery")
        public var opsAnalyticsQuery: Google.CloudLogging.OpsAnalyticsQuery?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var visibility: GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request.Create.Visibility?

        @inline(never)
        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            loggingQuery: Google.CloudLogging.LoggingQuery? = nil,
            name: String? = nil,
            opsAnalyticsQuery: Google.CloudLogging.OpsAnalyticsQuery? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            visibility: GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request.Create.Visibility? = nil
        ) {
            self.createTime = createTime
            self.description = description
            self.displayName = displayName
            self.loggingQuery = loggingQuery
            self.name = name
            self.opsAnalyticsQuery = opsAnalyticsQuery
            self.updateTime = updateTime
            self.visibility = visibility
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request {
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

extension GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        @Named("displayName")
        public var displayName: String?
        @Named("loggingQuery")
        public var loggingQuery: Google.CloudLogging.LoggingQuery?
        public var name: String?
        @Named("opsAnalyticsQuery")
        public var opsAnalyticsQuery: Google.CloudLogging.OpsAnalyticsQuery?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var visibility: GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request.Update.Visibility?

        @inline(never)
        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            displayName: String? = nil,
            loggingQuery: Google.CloudLogging.LoggingQuery? = nil,
            name: String? = nil,
            opsAnalyticsQuery: Google.CloudLogging.OpsAnalyticsQuery? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            visibility: GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request.Update.Visibility? = nil
        ) {
            self.createTime = createTime
            self.description = description
            self.displayName = displayName
            self.loggingQuery = loggingQuery
            self.name = name
            self.opsAnalyticsQuery = opsAnalyticsQuery
            self.updateTime = updateTime
            self.visibility = visibility
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request.Create.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VISIBILITY_UNSPECIFIED": .visibilityUnspecified
            case "PRIVATE": .`private`
            case "SHARED": .shared
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .visibilityUnspecified: "VISIBILITY_UNSPECIFIED"
        case .`private`: "PRIVATE"
        case .shared: "SHARED"
        case .other(let value): value
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request.Create {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case visibilityUnspecified
        case `private`
        case shared
        case other(String)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request.Update.Visibility {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "VISIBILITY_UNSPECIFIED": .visibilityUnspecified
            case "PRIVATE": .`private`
            case "SHARED": .shared
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .visibilityUnspecified: "VISIBILITY_UNSPECIFIED"
        case .`private`: "PRIVATE"
        case .shared: "SHARED"
        case .other(let value): value
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.SavedQueries.Request.Update {
    public enum Visibility: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case visibilityUnspecified
        case `private`
        case shared
        case other(String)
    }
}
