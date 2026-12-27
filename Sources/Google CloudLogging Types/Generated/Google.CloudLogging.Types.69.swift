public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FunctionApplication: Hashable, Sendable, JSON.Coded {
        public var parameters: [JSON]?
        public var type: String?

        public init(parameters: [JSON]? = nil, type: String? = nil) {
            self.parameters = parameters
            self.type = type
        }
    }
}
