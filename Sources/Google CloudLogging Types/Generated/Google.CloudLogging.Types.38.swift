import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct BucketOptions: Hashable, Sendable, JSON.Coded {
        @Named("explicitBuckets")
        public var explicitBuckets: Google.CloudLogging.ExplicitBuckets?
        @Named("exponentialBuckets")
        public var exponentialBuckets: Google.CloudLogging.ExponentialBuckets?
        @Named("linearBuckets")
        public var linearBuckets: Google.CloudLogging.LinearBuckets?

        public init(
            explicitBuckets: Google.CloudLogging.ExplicitBuckets? = nil,
            exponentialBuckets: Google.CloudLogging.ExponentialBuckets? = nil,
            linearBuckets: Google.CloudLogging.LinearBuckets? = nil
        ) {
            self.explicitBuckets = explicitBuckets
            self.exponentialBuckets = exponentialBuckets
            self.linearBuckets = linearBuckets
        }
    }
}
