public import IETF_RFC_9110
public import WorkOS_Types_1

extension WorkOS {
    @frozen public enum Failure: Swift.Error, Hashable, Sendable {
        case refused(IETF.RFC.`9110`.Status, code: String?, reason: String?)
        case unreachable
        case unreadable
    }
}
