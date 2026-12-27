public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateConnectionStandardAttributes: Hashable, Sendable, JSON.Coded {
        public var idpId: String?
        public var email: String?
        public var firstName: String?
        public var lastName: String?
        public var groups: String?
        public var name: String?

        public init(idpId: String? = nil, email: String? = nil, firstName: String? = nil, lastName: String? = nil, groups: String? = nil, name: String? = nil) {
            self.idpId = idpId
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
            self.groups = groups
            self.name = name
        }
    }
}
