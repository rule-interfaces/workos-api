public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultObjectList: Hashable, Sendable, JSON.Coded {
        public var data: [WorkOS.VaultObjectSummary]
        public var listMetadata: WorkOS.ListMetadata

        public init(data: [WorkOS.VaultObjectSummary], listMetadata: WorkOS.ListMetadata) {
            self.data = data
            self.listMetadata = listMetadata
        }
    }
}
