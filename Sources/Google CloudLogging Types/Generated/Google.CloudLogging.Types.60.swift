import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FieldSource: Hashable, Sendable, JSON.Coded {
        @Named("aliasRef")
        public var aliasRef: String?
        @Named("columnType")
        public var columnType: String?
        public var field: String?
        @Named("isJson")
        public var isJson: Bool?
        @Named("parentPath")
        public var parentPath: String?
        @Named("projectedField")
        public var projectedField: Google.CloudLogging.ProjectedField?

        public init(
            aliasRef: String? = nil,
            columnType: String? = nil,
            field: String? = nil,
            isJson: Bool? = nil,
            parentPath: String? = nil,
            projectedField: Google.CloudLogging.ProjectedField? = nil
        ) {
            self.aliasRef = aliasRef
            self.columnType = columnType
            self.field = field
            self.isJson = isJson
            self.parentPath = parentPath
            self.projectedField = projectedField
        }
    }
}
