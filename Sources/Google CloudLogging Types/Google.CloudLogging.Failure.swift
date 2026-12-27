public import IETF_RFC_9110

extension Google.CloudLogging {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(IETF.RFC.`9110`.Status, Explanation?)
        case unreachable
        case unreadable
    }
}
