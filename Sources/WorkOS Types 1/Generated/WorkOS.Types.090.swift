public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuerTrustList: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.IssuerTrustList.Object
        public var data: [WorkOS.IssuerTrust]
        public var listMetadata: WorkOS.IssuerTrustList.ListMetadata

        public init(data: [WorkOS.IssuerTrust], listMetadata: WorkOS.IssuerTrustList.ListMetadata) {
            self.data = data
            self.listMetadata = listMetadata
            self.object = .list
        }

        private init(object: WorkOS.IssuerTrustList.Object, data: [WorkOS.IssuerTrust], listMetadata: WorkOS.IssuerTrustList.ListMetadata) {
            self.object = object
            self.data = data
            self.listMetadata = listMetadata
        }
    }
}

extension WorkOS.IssuerTrustList.Object {
    public var description: String { rawValue }
}

extension WorkOS.IssuerTrustList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension WorkOS.IssuerTrustList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListMetadata: Hashable, Sendable, JSON.Coded {
        public var before: String?
        public var after: String?

        public init(before: String? = nil, after: String? = nil) {
            self.before = before
            self.after = after
        }
    }
}
