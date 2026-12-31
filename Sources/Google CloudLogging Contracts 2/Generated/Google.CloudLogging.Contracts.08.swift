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

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Views: Views.Interface, Sendable {
        public protocol Interface {
            var logs: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Logs { get }
            func getIamPolicy(
                organizationId: String,
                locationId: String,
                bucketId: String,
                viewId: String,
                _ query: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.GetIamPolicyQuery,
                _ request: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.GetIamPolicy
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Policy
            func setIamPolicy(
                organizationId: String,
                locationId: String,
                bucketId: String,
                viewId: String,
                _ query: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.SetIamPolicyQuery,
                _ request: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.SetIamPolicy
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.Policy
            func testIamPermissions(
                organizationId: String,
                locationId: String,
                bucketId: String,
                viewId: String,
                _ query: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.TestIamPermissionsQuery,
                _ request: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.TestIamPermissions
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.TestIamPermissionsResponse
            func list(
                organizationId: String,
                locationId: String,
                bucketId: String,
                _ query: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.ListQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.ListViewsResponse
            func create(
                organizationId: String,
                locationId: String,
                bucketId: String,
                _ query: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.CreateQuery,
                _ request: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.Create
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogView
            func get(
                organizationId: String,
                locationId: String,
                bucketId: String,
                viewId: String,
                _ query: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.GetQuery
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogView
            func update(
                organizationId: String,
                locationId: String,
                bucketId: String,
                viewId: String,
                _ query: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.UpdateQuery,
                _ request: GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.Update
            ) async throws(Google.CloudLogging.Failure) -> Google.CloudLogging.LogView
            func delete(organizationId: String, locationId: String, bucketId: String, viewId: String) async throws(Google.CloudLogging.Failure)
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views: HTTP.Interface {}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/organizations"
        \.organizationId
        "locations"
        \.locationId
        "buckets"
        \.bucketId
        "views"
        HTTP.Query.form(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.ListQuery.self)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/organizations"
        \.organizationId
        "locations"
        \.locationId
        "buckets"
        \.bucketId
        "views"
        HTTP.Query.form(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.CreateQuery.self)
        HTTP.Body.json(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.Create.self)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "v2/organizations"
        \.organizationId
        "locations"
        \.locationId
        "buckets"
        \.bucketId
        "views"
        \.viewId
        HTTP.Query.form(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.GetQuery.self)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "v2/organizations"
        \.organizationId
        "locations"
        \.locationId
        "buckets"
        \.bucketId
        "views"
        \.viewId
        HTTP.Query.form(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.UpdateQuery.self)
        HTTP.Body.json(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.Update.self)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "v2/organizations"
        \.organizationId
        "locations"
        \.locationId
        "buckets"
        \.bucketId
        "views"
        \.viewId
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.GetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/organizations"
        \.organizationId
        "locations"
        \.locationId
        "buckets"
        \.bucketId
        "views"
        HTTP.Segment.Value<String>(ending: ":getIamPolicy")
        HTTP.Query.form(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.GetIamPolicyQuery.self)
        HTTP.Body.json(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.GetIamPolicy.self)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.SetIamPolicy: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/organizations"
        \.organizationId
        "locations"
        \.locationId
        "buckets"
        \.bucketId
        "views"
        HTTP.Segment.Value<String>(ending: ":setIamPolicy")
        HTTP.Query.form(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.SetIamPolicyQuery.self)
        HTTP.Body.json(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.SetIamPolicy.self)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.TestIamPermissions: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "v2/organizations"
        \.organizationId
        "locations"
        \.locationId
        "buckets"
        \.bucketId
        "views"
        HTTP.Segment.Value<String>(ending: ":testIamPermissions")
        HTTP.Query.form(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.TestIamPermissionsQuery.self)
        HTTP.Body.json(GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request.TestIamPermissions.self)
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views {
    public enum Request {}
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request {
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

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct CreateQuery: Hashable, Sendable, Form.Coded {
        @Named("viewId")
        public var viewId: String?
        public var fields: String?

        public init(viewId: String? = nil, fields: String? = nil) {
            self.viewId = viewId
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var filter: String?
        public var name: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            filter: String? = nil,
            name: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.description = description
            self.filter = filter
            self.name = name
            self.updateTime = updateTime
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request {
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

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        @Named("createTime")
        public var createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var filter: String?
        public var name: String?
        @Named("updateTime")
        public var updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            createTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            filter: String? = nil,
            name: String? = nil,
            updateTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.createTime = createTime
            self.description = description
            self.filter = filter
            self.name = name
            self.updateTime = updateTime
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct GetIamPolicyQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetIamPolicy: Hashable, Sendable, JSON.Coded {
        public var options: Google.CloudLogging.GetPolicyOptions?

        public init(options: Google.CloudLogging.GetPolicyOptions? = nil) {
            self.options = options
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct SetIamPolicyQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SetIamPolicy: Hashable, Sendable, JSON.Coded {
        public var policy: Google.CloudLogging.Policy
        @Named("updateMask")
        public var updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>?

        public init(policy: Google.CloudLogging.Policy, updateMask: Coder::Coder.Text<Google.ProtocolBuffers.FieldMask>? = nil) {
            self.policy = policy
            self.updateMask = updateMask
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct TestIamPermissionsQuery: Hashable, Sendable, Form.Coded {
        public var fields: String?

        public init(fields: String? = nil) {
            self.fields = fields
        }
    }
}

extension GoogleCloudLoggingContracts2.Organizations.Locations.Buckets.Views.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestIamPermissions: Hashable, Sendable, JSON.Coded {
        public var permissions: [String]?

        public init(permissions: [String]? = nil) {
            self.permissions = permissions
        }
    }
}
