public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SummaryField: Hashable, Sendable, JSON.Coded {
        public var field: String?

        public init(field: String? = nil) {
            self.field = field
        }
    }
}
