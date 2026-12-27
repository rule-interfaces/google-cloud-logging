public import Coder
import Coder_Macros
public import Google_Protocol_Buffers
import Google_Protocol_Buffers_JSON
public import JSON
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct HttpRequest: Hashable, Sendable, JSON.Coded {
        @Named("cacheFillBytes")
        public var cacheFillBytes: Coder::Coder.Text<Int64>?
        @Named("cacheHit")
        public var cacheHit: Bool?
        @Named("cacheLookup")
        public var cacheLookup: Bool?
        @Named("cacheValidatedWithOriginServer")
        public var cacheValidatedWithOriginServer: Bool?
        public var latency: Coder::Coder.Text<Google.ProtocolBuffers.Duration>?
        public var `protocol`: String?
        public var referer: String?
        @Named("remoteIp")
        public var remoteIp: String?
        @Named("requestMethod")
        public var requestMethod: String?
        @Named("requestSize")
        public var requestSize: Coder::Coder.Text<Int64>?
        @Named("requestUrl")
        public var requestUrl: String?
        @Named("responseSize")
        public var responseSize: Coder::Coder.Text<Int64>?
        @Named("serverIp")
        public var serverIp: String?
        public var status: Int32?
        @Named("userAgent")
        public var userAgent: String?

        public init(
            cacheFillBytes: Coder::Coder.Text<Int64>? = nil,
            cacheHit: Bool? = nil,
            cacheLookup: Bool? = nil,
            cacheValidatedWithOriginServer: Bool? = nil,
            latency: Coder::Coder.Text<Google.ProtocolBuffers.Duration>? = nil,
            protocol: String? = nil,
            referer: String? = nil,
            remoteIp: String? = nil,
            requestMethod: String? = nil,
            requestSize: Coder::Coder.Text<Int64>? = nil,
            requestUrl: String? = nil,
            responseSize: Coder::Coder.Text<Int64>? = nil,
            serverIp: String? = nil,
            status: Int32? = nil,
            userAgent: String? = nil
        ) {
            self.cacheFillBytes = cacheFillBytes
            self.cacheHit = cacheHit
            self.cacheLookup = cacheLookup
            self.cacheValidatedWithOriginServer = cacheValidatedWithOriginServer
            self.latency = latency
            self.`protocol` = `protocol`
            self.referer = referer
            self.remoteIp = remoteIp
            self.requestMethod = requestMethod
            self.requestSize = requestSize
            self.requestUrl = requestUrl
            self.responseSize = responseSize
            self.serverIp = serverIp
            self.status = status
            self.userAgent = userAgent
        }
    }
}
