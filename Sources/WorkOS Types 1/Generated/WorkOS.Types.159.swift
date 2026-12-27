public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtectedResourcePermission: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.ProtectedResourcePermission.Object
        public var permissionId: String
        public var permissionSlug: String
        public var kind: WorkOS.ProtectedResourcePermission.Kind
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            permissionId: String,
            permissionSlug: String,
            kind: WorkOS.ProtectedResourcePermission.Kind,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.permissionId = permissionId
            self.permissionSlug = permissionSlug
            self.kind = kind
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.object = .protectedResourcePermission
        }

        private init(
            object: WorkOS.ProtectedResourcePermission.Object,
            permissionId: String,
            permissionSlug: String,
            kind: WorkOS.ProtectedResourcePermission.Kind,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.object = object
            self.permissionId = permissionId
            self.permissionSlug = permissionSlug
            self.kind = kind
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension WorkOS.ProtectedResourcePermission.Object {
    public var description: String { rawValue }
}

extension WorkOS.ProtectedResourcePermission.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "static": .`static`
            case "rbac": .rbac
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .`static`: "static"
        case .rbac: "rbac"
        case .other(let value): value
        }
    }
}

extension WorkOS.ProtectedResourcePermission {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectedResourcePermission = "protected_resource_permission"
    }
}

extension WorkOS.ProtectedResourcePermission {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case `static`
        case rbac
        case other(String)
    }
}
