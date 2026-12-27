public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationDomainData: Hashable, Sendable, JSON.Coded {
        public var domain: String
        public var state: WorkOS.OrganizationDomainData.State

        public init(domain: String, state: WorkOS.OrganizationDomainData.State) {
            self.domain = domain
            self.state = state
        }
    }
}

extension WorkOS.OrganizationDomainData.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "verified": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .verified: "verified"
        case .other(let value): value
        }
    }
}

extension WorkOS.OrganizationDomainData {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case verified
        case other(String)
    }
}
