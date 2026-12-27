public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataIntegrationFinishConnectionResponse: Hashable, Sendable, JSON.Coded {
        public var connectedAccount: WorkOS.ConnectedAccount

        public init(connectedAccount: WorkOS.ConnectedAccount) {
            self.connectedAccount = connectedAccount
        }
    }
}
