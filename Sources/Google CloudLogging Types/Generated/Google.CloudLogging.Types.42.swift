public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecentQuery: Hashable, Sendable, JSON.Coded {
        @Named("lastRunTime")
        public var lastRunTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        @Named("loggingQuery")
        public var loggingQuery: Google.CloudLogging.LoggingQuery?
        public var name: String?
        @Named("opsAnalyticsQuery")
        public var opsAnalyticsQuery: Google.CloudLogging.OpsAnalyticsQuery?

        @inline(never)
        public init(
            lastRunTime: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            loggingQuery: Google.CloudLogging.LoggingQuery? = nil,
            name: String? = nil,
            opsAnalyticsQuery: Google.CloudLogging.OpsAnalyticsQuery? = nil
        ) {
            self.lastRunTime = lastRunTime
            self.loggingQuery = loggingQuery
            self.name = name
            self.opsAnalyticsQuery = opsAnalyticsQuery
        }
    }
}
