import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CmekSettings: Hashable, Sendable, JSON.Coded {
        @Named("kmsKeyName")
        public var kmsKeyName: String?
        @Named("kmsKeyVersionName")
        public var kmsKeyVersionName: String?
        public var name: String?
        @Named("serviceAccountId")
        public var serviceAccountId: String?

        public init(kmsKeyName: String? = nil, kmsKeyVersionName: String? = nil, name: String? = nil, serviceAccountId: String? = nil) {
            self.kmsKeyName = kmsKeyName
            self.kmsKeyVersionName = kmsKeyVersionName
            self.name = name
            self.serviceAccountId = serviceAccountId
        }
    }
}
