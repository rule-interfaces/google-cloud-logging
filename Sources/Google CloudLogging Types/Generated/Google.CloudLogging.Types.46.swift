public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AppHub: Hashable, Sendable, JSON.Coded {
        public var application: Google.CloudLogging.AppHubApplication?
        public var service: Google.CloudLogging.AppHubService?
        public var workload: Google.CloudLogging.AppHubWorkload?

        public init(application: Google.CloudLogging.AppHubApplication? = nil, service: Google.CloudLogging.AppHubService? = nil, workload: Google.CloudLogging.AppHubWorkload? = nil) {
            self.application = application
            self.service = service
            self.workload = workload
        }
    }
}
