import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TailLogEntriesResponse: Hashable, Sendable, JSON.Coded {
        public var entries: [Google.CloudLogging.LogEntry]?
        @Named("suppressionInfo")
        public var suppressionInfo: [Google.CloudLogging.SuppressionInfo]?

        public init(entries: [Google.CloudLogging.LogEntry]? = nil, suppressionInfo: [Google.CloudLogging.SuppressionInfo]? = nil) {
            self.entries = entries
            self.suppressionInfo = suppressionInfo
        }
    }
}
