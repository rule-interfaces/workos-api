public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthkitOauthResource: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.AuthkitOauthResource.Object
        public var id: String
        public var uri: String
        public var `default`: Bool
        public var createdAt: String
        public var updatedAt: String

        public init(id: String, uri: String, default: Bool, createdAt: String, updatedAt: String) {
            self.id = id
            self.uri = uri
            self.`default` = `default`
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.object = .authkitOauthResource
        }

        private init(object: WorkOS.AuthkitOauthResource.Object, id: String, uri: String, default: Bool, createdAt: String, updatedAt: String) {
            self.object = object
            self.id = id
            self.uri = uri
            self.`default` = `default`
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension WorkOS.AuthkitOauthResource.Object {
    public var description: String { rawValue }
}

extension WorkOS.AuthkitOauthResource {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authkitOauthResource = "authkit_oauth_resource"
    }
}
