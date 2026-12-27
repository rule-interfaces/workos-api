public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserRoleAssignment: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.UserRoleAssignment.Object
        public var id: String
        public var organizationMembershipId: String
        public var role: WorkOS.SlimRole
        public var resource: WorkOS.UserRoleAssignment.Resource
        public var source: WorkOS.UserRoleAssignment.Source
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: String,
            organizationMembershipId: String,
            role: WorkOS.SlimRole,
            resource: WorkOS.UserRoleAssignment.Resource,
            source: WorkOS.UserRoleAssignment.Source,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.id = id
            self.organizationMembershipId = organizationMembershipId
            self.role = role
            self.resource = resource
            self.source = source
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.object = .roleAssignment
        }

        private init(
            object: WorkOS.UserRoleAssignment.Object,
            id: String,
            organizationMembershipId: String,
            role: WorkOS.SlimRole,
            resource: WorkOS.UserRoleAssignment.Resource,
            source: WorkOS.UserRoleAssignment.Source,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.object = object
            self.id = id
            self.organizationMembershipId = organizationMembershipId
            self.role = role
            self.resource = resource
            self.source = source
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension WorkOS.UserRoleAssignment.Object {
    public var description: String { rawValue }
}

extension WorkOS.UserRoleAssignment.Source.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "direct": .direct
            case "group": .group
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .direct: "direct"
        case .group: "group"
        case .other(let value): value
        }
    }
}

extension WorkOS.UserRoleAssignment.Source {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case direct
        case group
        case other(String)
    }
}

extension WorkOS.UserRoleAssignment.Source {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Group: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
        }
    }
}

extension WorkOS.UserRoleAssignment {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case roleAssignment = "role_assignment"
    }
}

extension WorkOS.UserRoleAssignment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Resource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var externalId: String
        public var resourceTypeSlug: String

        public init(id: String, externalId: String, resourceTypeSlug: String) {
            self.id = id
            self.externalId = externalId
            self.resourceTypeSlug = resourceTypeSlug
        }
    }
}

extension WorkOS.UserRoleAssignment {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Source: Hashable, Sendable, JSON.Coded {
        public var type: WorkOS.UserRoleAssignment.Source.TypeValue
        public var groupRoleAssignmentId: String?
        public var group: WorkOS.UserRoleAssignment.Source.Group?

        public init(type: WorkOS.UserRoleAssignment.Source.TypeValue, groupRoleAssignmentId: String? = nil, group: WorkOS.UserRoleAssignment.Source.Group? = nil) {
            self.type = type
            self.groupRoleAssignmentId = groupRoleAssignmentId
            self.group = group
        }
    }
}
