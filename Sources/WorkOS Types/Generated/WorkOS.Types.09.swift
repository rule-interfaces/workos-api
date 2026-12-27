public import JSON
public import JSON_Macros
public import WorkOS_Types_1

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultObjectWithoutValue: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var metadata: WorkOS.VaultObjectMetadata
        public var name: String

        public init(id: String, metadata: WorkOS.VaultObjectMetadata, name: String) {
            self.id = id
            self.metadata = metadata
            self.name = name
        }
    }
}
