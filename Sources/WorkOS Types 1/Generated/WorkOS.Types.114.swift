public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JwtTemplate: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.JwtTemplate.Object
        public var content: String
        public var createdAt: String
        public var updatedAt: String

        public init(content: String, createdAt: String, updatedAt: String) {
            self.content = content
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.object = .jwtTemplate
        }

        private init(object: WorkOS.JwtTemplate.Object, content: String, createdAt: String, updatedAt: String) {
            self.object = object
            self.content = content
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension WorkOS.JwtTemplate.Object {
    public var description: String { rawValue }
}

extension WorkOS.JwtTemplate {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case jwtTemplate = "jwt_template"
    }
}
