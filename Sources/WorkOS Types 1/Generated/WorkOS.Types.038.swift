public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateOAuthApplication: Hashable, Sendable, JSON.Coded {
        public var name: String
        public let applicationType: WorkOS.CreateOAuthApplication.ApplicationType
        public var isFirstParty: Bool
        public var description: String?
        public var scopes: [String]?
        public var redirectUris: [WorkOS.RedirectUriInput]?
        public var corsOrigins: [String]?
        public var usesPkce: Bool?
        public var organizationId: String?

        public init(
            name: String,
            isFirstParty: Bool,
            description: String? = nil,
            scopes: [String]? = nil,
            redirectUris: [WorkOS.RedirectUriInput]? = nil,
            corsOrigins: [String]? = nil,
            usesPkce: Bool? = nil,
            organizationId: String? = nil
        ) {
            self.name = name
            self.isFirstParty = isFirstParty
            self.description = description
            self.scopes = scopes
            self.redirectUris = redirectUris
            self.corsOrigins = corsOrigins
            self.usesPkce = usesPkce
            self.organizationId = organizationId
            self.applicationType = .oauth
        }

        private init(
            name: String,
            applicationType: WorkOS.CreateOAuthApplication.ApplicationType,
            isFirstParty: Bool,
            description: String?,
            scopes: [String]?,
            redirectUris: [WorkOS.RedirectUriInput]?,
            corsOrigins: [String]?,
            usesPkce: Bool?,
            organizationId: String?
        ) {
            self.name = name
            self.applicationType = applicationType
            self.isFirstParty = isFirstParty
            self.description = description
            self.scopes = scopes
            self.redirectUris = redirectUris
            self.corsOrigins = corsOrigins
            self.usesPkce = usesPkce
            self.organizationId = organizationId
        }
    }
}

extension WorkOS.CreateOAuthApplication.ApplicationType {
    public var description: String { rawValue }
}

extension WorkOS.CreateOAuthApplication {
    public enum ApplicationType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oauth
    }
}
