public import WorkOS_Types

extension WorkOS.Path {
    public struct Widgets: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path {
    public var widgets: WorkOS.Path.Widgets { .init(contract: contract) }
}
