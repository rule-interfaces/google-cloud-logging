import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListOperationsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        public var operations: [Google.CloudLogging.Operation]?
        public var unreachable: [String]?

        public init(nextPageToken: String? = nil, operations: [Google.CloudLogging.Operation]? = nil, unreachable: [String]? = nil) {
            self.nextPageToken = nextPageToken
            self.operations = operations
            self.unreachable = unreachable
        }
    }
}
