public import Coder
public import IETF_RFC_3339
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3339
import JSON_IETF_RFC_3986
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectApplication: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.ConnectApplication.Object
        public var id: String
        public var clientId: String
        public var name: String
        public var scopes: [String]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var applicationType: WorkOS.ConnectApplication.ApplicationType
        public var description: String?
        public var redirectUris: [WorkOS.ConnectApplication.RedirectUris]?
        public var corsOrigins: [String]?
        public var usesPkce: Bool?
        public var isFirstParty: Bool?
        public var wasDynamicallyRegistered: Bool?
        public var organizationId: String?

        public init(
            id: String,
            clientId: String,
            name: String,
            scopes: [String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            applicationType: WorkOS.ConnectApplication.ApplicationType,
            description: String? = nil,
            redirectUris: [WorkOS.ConnectApplication.RedirectUris]? = nil,
            corsOrigins: [String]? = nil,
            usesPkce: Bool? = nil,
            isFirstParty: Bool? = nil,
            wasDynamicallyRegistered: Bool? = nil,
            organizationId: String? = nil
        ) {
            self.id = id
            self.clientId = clientId
            self.name = name
            self.scopes = scopes
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.applicationType = applicationType
            self.description = description
            self.redirectUris = redirectUris
            self.corsOrigins = corsOrigins
            self.usesPkce = usesPkce
            self.isFirstParty = isFirstParty
            self.wasDynamicallyRegistered = wasDynamicallyRegistered
            self.organizationId = organizationId
            self.object = .connectApplication
        }

        private init(
            object: WorkOS.ConnectApplication.Object,
            id: String,
            clientId: String,
            name: String,
            scopes: [String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            applicationType: WorkOS.ConnectApplication.ApplicationType,
            description: String?,
            redirectUris: [WorkOS.ConnectApplication.RedirectUris]?,
            corsOrigins: [String]?,
            usesPkce: Bool?,
            isFirstParty: Bool?,
            wasDynamicallyRegistered: Bool?,
            organizationId: String?
        ) {
            self.object = object
            self.id = id
            self.clientId = clientId
            self.name = name
            self.scopes = scopes
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.applicationType = applicationType
            self.description = description
            self.redirectUris = redirectUris
            self.corsOrigins = corsOrigins
            self.usesPkce = usesPkce
            self.isFirstParty = isFirstParty
            self.wasDynamicallyRegistered = wasDynamicallyRegistered
            self.organizationId = organizationId
        }
    }
}

extension WorkOS.ConnectApplication.Object {
    public var description: String { rawValue }
}

extension WorkOS.ConnectApplication.ApplicationType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "oauth": .oauth
            case "m2m": .m2m
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .oauth: "oauth"
        case .m2m: "m2m"
        case .other(let value): value
        }
    }
}

extension WorkOS.ConnectApplication {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectApplication = "connect_application"
    }
}

extension WorkOS.ConnectApplication {
    public enum ApplicationType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case oauth
        case m2m
        case other(String)
    }
}

extension WorkOS.ConnectApplication {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RedirectUris: Hashable, Sendable, JSON.Coded {
        public var uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var `default`: Bool

        public init(uri: Coder::Coder.Text<IETF.RFC.`3986`.URI>, default: Bool) {
            self.uri = uri
            self.`default` = `default`
        }
    }
}
