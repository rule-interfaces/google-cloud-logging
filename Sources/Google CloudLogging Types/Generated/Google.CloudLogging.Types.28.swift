public import Coder
import Coder_Macros
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Google.CloudLogging {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogEntry: Hashable, Sendable, JSON.Coded {
        public var apphub: Google.CloudLogging.AppHub?
        @Named("apphubDestination")
        public var apphubDestination: Google.CloudLogging.AppHub?
        @Named("apphubSource")
        public var apphubSource: Google.CloudLogging.AppHub?
        @Named("errorGroups")
        public var errorGroups: [Google.CloudLogging.LogErrorGroup]?
        @Named("httpRequest")
        public var httpRequest: Google.CloudLogging.HttpRequest?
        @Named("insertId")
        public var insertId: String?
        @Named("jsonPayload")
        public var jsonPayload: [String: JSON]?
        public var labels: [String: String]?
        @Named("logName")
        public var logName: String?
        public var metadata: Google.CloudLogging.MonitoredResourceMetadata?
        public var operation: Google.CloudLogging.LogEntryOperation?
        public var otel: [String: JSON]?
        @Named("protoPayload")
        public var protoPayload: [String: JSON]?
        @Named("receiveTimestamp")
        public var receiveTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var resource: Google.CloudLogging.MonitoredResource?
        public var severity: Google.CloudLogging.LogEntry.Severity?
        @Named("sourceLocation")
        public var sourceLocation: Google.CloudLogging.LogEntrySourceLocation?
        @Named("spanId")
        public var spanId: String?
        public var split: Google.CloudLogging.LogSplit?
        @Named("textPayload")
        public var textPayload: String?
        public var timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var trace: String?
        @Named("traceSampled")
        public var traceSampled: Bool?

        @inline(never)
        public init(
            apphub: Google.CloudLogging.AppHub? = nil,
            apphubDestination: Google.CloudLogging.AppHub? = nil,
            apphubSource: Google.CloudLogging.AppHub? = nil,
            errorGroups: [Google.CloudLogging.LogErrorGroup]? = nil,
            httpRequest: Google.CloudLogging.HttpRequest? = nil,
            insertId: String? = nil,
            jsonPayload: [String: JSON]? = nil,
            labels: [String: String]? = nil,
            logName: String? = nil,
            metadata: Google.CloudLogging.MonitoredResourceMetadata? = nil,
            operation: Google.CloudLogging.LogEntryOperation? = nil,
            otel: [String: JSON]? = nil,
            protoPayload: [String: JSON]? = nil,
            receiveTimestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            resource: Google.CloudLogging.MonitoredResource? = nil,
            severity: Google.CloudLogging.LogEntry.Severity? = nil,
            sourceLocation: Google.CloudLogging.LogEntrySourceLocation? = nil,
            spanId: String? = nil,
            split: Google.CloudLogging.LogSplit? = nil,
            textPayload: String? = nil,
            timestamp: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            trace: String? = nil,
            traceSampled: Bool? = nil
        ) {
            self.apphub = apphub
            self.apphubDestination = apphubDestination
            self.apphubSource = apphubSource
            self.errorGroups = errorGroups
            self.httpRequest = httpRequest
            self.insertId = insertId
            self.jsonPayload = jsonPayload
            self.labels = labels
            self.logName = logName
            self.metadata = metadata
            self.operation = operation
            self.otel = otel
            self.protoPayload = protoPayload
            self.receiveTimestamp = receiveTimestamp
            self.resource = resource
            self.severity = severity
            self.sourceLocation = sourceLocation
            self.spanId = spanId
            self.split = split
            self.textPayload = textPayload
            self.timestamp = timestamp
            self.trace = trace
            self.traceSampled = traceSampled
        }
    }
}

extension Google.CloudLogging.LogEntry.Severity {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DEFAULT": .`default`
            case "DEBUG": .debug
            case "INFO": .info
            case "NOTICE": .notice
            case "WARNING": .warning
            case "ERROR": .error
            case "CRITICAL": .critical
            case "ALERT": .alert
            case "EMERGENCY": .emergency
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`default`: "DEFAULT"
        case .debug: "DEBUG"
        case .info: "INFO"
        case .notice: "NOTICE"
        case .warning: "WARNING"
        case .error: "ERROR"
        case .critical: "CRITICAL"
        case .alert: "ALERT"
        case .emergency: "EMERGENCY"
        case .other(let value): value
        }
    }
}

extension Google.CloudLogging.LogEntry {
    public enum Severity: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `default`
        case debug
        case info
        case notice
        case warning
        case error
        case critical
        case alert
        case emergency
        case other(String)
    }
}
