import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Settings: Hashable, Sendable, JSON.Coded {
        @Named("defaultSinkConfig")
        public var defaultSinkConfig: Google.CloudLogging.DefaultSinkConfig?
        @Named("disableDefaultSink")
        public var disableDefaultSink: Bool?
        @Named("kmsKeyName")
        public var kmsKeyName: String?
        @Named("kmsServiceAccountId")
        public var kmsServiceAccountId: String?
        @Named("loggingServiceAccountId")
        public var loggingServiceAccountId: String?
        public var name: String?
        @Named("storageLocation")
        public var storageLocation: String?

        public init(
            defaultSinkConfig: Google.CloudLogging.DefaultSinkConfig? = nil,
            disableDefaultSink: Bool? = nil,
            kmsKeyName: String? = nil,
            kmsServiceAccountId: String? = nil,
            loggingServiceAccountId: String? = nil,
            name: String? = nil,
            storageLocation: String? = nil
        ) {
            self.defaultSinkConfig = defaultSinkConfig
            self.disableDefaultSink = disableDefaultSink
            self.kmsKeyName = kmsKeyName
            self.kmsServiceAccountId = kmsServiceAccountId
            self.loggingServiceAccountId = loggingServiceAccountId
            self.name = name
            self.storageLocation = storageLocation
        }
    }
}
