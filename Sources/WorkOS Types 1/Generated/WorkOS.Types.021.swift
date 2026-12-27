public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserObject: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var email: String
        public var firstName: String?
        public var lastName: String?
        public var name: String?
        public var metadata: [String: String]?

        public init(id: String, email: String, firstName: String? = nil, lastName: String? = nil, name: String? = nil, metadata: [String: String]? = nil) {
            self.id = id
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
            self.name = name
            self.metadata = metadata
        }
    }
}
