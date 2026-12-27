public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ExplicitBuckets: Hashable, Sendable, JSON.Coded {
        public var bounds: [Double]?

        public init(bounds: [Double]? = nil) {
            self.bounds = bounds
        }
    }
}
