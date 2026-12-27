public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultKeyListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [WorkOS.VaultKeySummary]
        public var listMetadata: WorkOS.ListMetadata

        public init(data: [WorkOS.VaultKeySummary], listMetadata: WorkOS.ListMetadata) {
            self.data = data
            self.listMetadata = listMetadata
        }
    }
}
