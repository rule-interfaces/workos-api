public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtectedResource: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.ProtectedResource.Object
        public var id: String
        public var kind: WorkOS.ProtectedResource.Kind
        public var name: String
        public var slug: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: String,
            kind: WorkOS.ProtectedResource.Kind,
            name: String,
            slug: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.id = id
            self.kind = kind
            self.name = name
            self.slug = slug
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.object = .protectedResource
        }

        private init(
            object: WorkOS.ProtectedResource.Object,
            id: String,
            kind: WorkOS.ProtectedResource.Kind,
            name: String,
            slug: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.object = object
            self.id = id
            self.kind = kind
            self.name = name
            self.slug = slug
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension WorkOS.ProtectedResource.Object {
    public var description: String { rawValue }
}

extension WorkOS.ProtectedResource.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "mcp": .mcp
            case "api": .api
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .mcp: "mcp"
        case .api: "api"
        case .other(let value): value
        }
    }
}

extension WorkOS.ProtectedResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectedResource = "protected_resource"
    }
}

extension WorkOS.ProtectedResource {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case mcp
        case api
        case other(String)
    }
}
