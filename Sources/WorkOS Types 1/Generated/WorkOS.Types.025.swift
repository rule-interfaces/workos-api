public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReplaceGroupRoleAssignmentEntry: Hashable, Sendable, JSON.Coded {
        public var roleSlug: String
        public var resourceId: String?
        public var resourceExternalId: String?
        public var resourceTypeSlug: String?

        public init(roleSlug: String, resourceId: String? = nil, resourceExternalId: String? = nil, resourceTypeSlug: String? = nil) {
            self.roleSlug = roleSlug
            self.resourceId = resourceId
            self.resourceExternalId = resourceExternalId
            self.resourceTypeSlug = resourceTypeSlug
        }
    }
}
