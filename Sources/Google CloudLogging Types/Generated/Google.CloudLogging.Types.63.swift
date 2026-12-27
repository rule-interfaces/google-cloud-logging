public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppHubApplication: Hashable, Sendable, JSON.Coded {
        public var container: String?
        public var id: String?
        public var location: String?

        public init(container: String? = nil, id: String? = nil, location: String? = nil) {
            self.container = container
            self.id = id
            self.location = location
        }
    }
}
