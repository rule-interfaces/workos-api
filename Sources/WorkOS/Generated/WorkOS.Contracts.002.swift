public import WorkOS_Types

extension WorkOS {
    public struct Path: Sendable {
        package let contract: WorkOSContracts.API

        public init(_ api: WorkOSContracts.API) { contract = api }
    }
}

extension WorkOS.Path {
    public struct Agents: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path {
    public var agents: WorkOS.Path.Agents { .init(contract: contract) }
}
