public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupRoleAssignment: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.GroupRoleAssignment.Object
        public var id: String
        public var groupId: String
        public var role: WorkOS.SlimRole
        public var resource: WorkOS.GroupRoleAssignment.Resource
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: String,
            groupId: String,
            role: WorkOS.SlimRole,
            resource: WorkOS.GroupRoleAssignment.Resource,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.id = id
            self.groupId = groupId
            self.role = role
            self.resource = resource
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.object = .groupRoleAssignment
        }

        private init(
            object: WorkOS.GroupRoleAssignment.Object,
            id: String,
            groupId: String,
            role: WorkOS.SlimRole,
            resource: WorkOS.GroupRoleAssignment.Resource,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.object = object
            self.id = id
            self.groupId = groupId
            self.role = role
            self.resource = resource
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension WorkOS.GroupRoleAssignment.Object {
    public var description: String { rawValue }
}

extension WorkOS.GroupRoleAssignment {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupRoleAssignment = "group_role_assignment"
    }
}

extension WorkOS.GroupRoleAssignment {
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
