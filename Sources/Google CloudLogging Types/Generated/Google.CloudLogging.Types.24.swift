import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BigQueryOptions: Hashable, Sendable, JSON.Coded {
        @Named("usePartitionedTables")
        public var usePartitionedTables: Bool?
        @Named("usesTimestampColumnPartitioning")
        public var usesTimestampColumnPartitioning: Bool?

        public init(usePartitionedTables: Bool? = nil, usesTimestampColumnPartitioning: Bool? = nil) {
            self.usePartitionedTables = usePartitionedTables
            self.usesTimestampColumnPartitioning = usesTimestampColumnPartitioning
        }
    }
}
