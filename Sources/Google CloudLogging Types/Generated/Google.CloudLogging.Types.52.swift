import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogSplit: Hashable, Sendable, JSON.Coded {
        public var index: Int32?
        @Named("totalSplits")
        public var totalSplits: Int32?
        public var uid: String?

        public init(index: Int32? = nil, totalSplits: Int32? = nil, uid: String? = nil) {
            self.index = index
            self.totalSplits = totalSplits
            self.uid = uid
        }
    }
}
