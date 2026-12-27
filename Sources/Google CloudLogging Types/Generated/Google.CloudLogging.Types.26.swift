import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListLogEntriesResponse: Hashable, Sendable, JSON.Coded {
        public var entries: [Google.CloudLogging.LogEntry]?
        @Named("nextPageToken")
        public var nextPageToken: String?

        public init(entries: [Google.CloudLogging.LogEntry]? = nil, nextPageToken: String? = nil) {
            self.entries = entries
            self.nextPageToken = nextPageToken
        }
    }
}
