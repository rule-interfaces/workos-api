public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VersionListResponse: Hashable, Sendable, JSON.Coded {
        public var data: [WorkOS.VaultObjectVersion]
        public var listMetadata: WorkOS.ListMetadata

        public init(data: [WorkOS.VaultObjectVersion], listMetadata: WorkOS.ListMetadata) {
            self.data = data
            self.listMetadata = listMetadata
        }
    }
}
