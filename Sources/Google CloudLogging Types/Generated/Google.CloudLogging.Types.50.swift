public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogEntryOperation: Hashable, Sendable, JSON.Coded {
        public var first: Bool?
        public var id: String?
        public var last: Bool?
        public var producer: String?

        public init(first: Bool? = nil, id: String? = nil, last: Bool? = nil, producer: String? = nil) {
            self.first = first
            self.id = id
            self.last = last
            self.producer = producer
        }
    }
}
