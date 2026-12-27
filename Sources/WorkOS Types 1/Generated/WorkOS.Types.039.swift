public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateM2MApplication: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let applicationType: WorkOS.CreateM2MApplication.ApplicationType
        public var organizationId: String
        public var description: String?
        public var scopes: [String]?

        public init(name: String, organizationId: String, description: String? = nil, scopes: [String]? = nil) {
            self.name = name
            self.organizationId = organizationId
            self.description = description
            self.scopes = scopes
            self.applicationType = .m2m
        }

        private init(name: String, applicationType: WorkOS.CreateM2MApplication.ApplicationType, organizationId: String, description: String?, scopes: [String]?) {
            self.name = name
            self.applicationType = applicationType
            self.organizationId = organizationId
            self.description = description
            self.scopes = scopes
        }
    }
}

extension WorkOS.CreateM2MApplication.ApplicationType {
    public var description: String { rawValue }
}

extension WorkOS.CreateM2MApplication {
    public enum ApplicationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case m2m
    }
}
