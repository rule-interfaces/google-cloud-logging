import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GetPolicyOptions: Hashable, Sendable, JSON.Coded {
        @Named("requestedPolicyVersion")
        public var requestedPolicyVersion: Int32?

        public init(requestedPolicyVersion: Int32? = nil) {
            self.requestedPolicyVersion = requestedPolicyVersion
        }
    }
}
