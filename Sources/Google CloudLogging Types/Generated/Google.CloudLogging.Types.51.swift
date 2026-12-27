public import Coder
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogEntrySourceLocation: Hashable, Sendable, JSON.Coded {
        public var file: String?
        public var function: String?
        public var line: Coder::Coder.Text<Int64>?

        public init(file: String? = nil, function: String? = nil, line: Coder::Coder.Text<Int64>? = nil) {
            self.file = file
            self.function = function
            self.line = line
        }
    }
}
