import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppHubWorkload: Hashable, Sendable, JSON.Coded {
        @Named("criticalityType")
        public var criticalityType: String?
        @Named("environmentType")
        public var environmentType: String?
        public var id: String?

        public init(criticalityType: String? = nil, environmentType: String? = nil, id: String? = nil) {
            self.criticalityType = criticalityType
            self.environmentType = environmentType
            self.id = id
        }
    }
}
