import Coder_Macros
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListMonitoredResourceDescriptorsResponse: Hashable, Sendable, JSON.Coded {
        @Named("nextPageToken")
        public var nextPageToken: String?
        @Named("resourceDescriptors")
        public var resourceDescriptors: [Google.CloudLogging.MonitoredResourceDescriptor]?

        public init(nextPageToken: String? = nil, resourceDescriptors: [Google.CloudLogging.MonitoredResourceDescriptor]? = nil) {
            self.nextPageToken = nextPageToken
            self.resourceDescriptors = resourceDescriptors
        }
    }
}
