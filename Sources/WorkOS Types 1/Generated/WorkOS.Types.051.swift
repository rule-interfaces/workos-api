public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Connection: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Connection.Object
        public var id: String
        public var connectionType: WorkOS.Connection.ConnectionType
        public var name: String
        public var state: WorkOS.Connection.State
        public var status: WorkOS.Connection.Status
        public var domains: [WorkOS.Connection.Domains]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var organizationId: String?

        public init(
            id: String,
            connectionType: WorkOS.Connection.ConnectionType,
            name: String,
            state: WorkOS.Connection.State,
            status: WorkOS.Connection.Status,
            domains: [WorkOS.Connection.Domains],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            organizationId: String? = nil
        ) {
            self.id = id
            self.connectionType = connectionType
            self.name = name
            self.state = state
            self.status = status
            self.domains = domains
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.organizationId = organizationId
            self.object = .connection
        }

        private init(
            object: WorkOS.Connection.Object,
            id: String,
            connectionType: WorkOS.Connection.ConnectionType,
            name: String,
            state: WorkOS.Connection.State,
            status: WorkOS.Connection.Status,
            domains: [WorkOS.Connection.Domains],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            organizationId: String?
        ) {
            self.object = object
            self.id = id
            self.connectionType = connectionType
            self.name = name
            self.state = state
            self.status = status
            self.domains = domains
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.organizationId = organizationId
        }
    }
}

extension WorkOS.Connection.Object {
    public var description: String { rawValue }
}

extension WorkOS.Connection.ConnectionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Pending": .pending
            case "ADFSSAML": .adfssaml
            case "AdpOidc": .adpOidc
            case "AppleOAuth": .appleOAuth
            case "Auth0Migration": .auth0Migration
            case "Auth0SAML": .auth0Saml
            case "AzureSAML": .azureSaml
            case "BitbucketOAuth": .bitbucketOAuth
            case "CasSAML": .casSaml
            case "ClassLinkSAML": .classLinkSaml
            case "CleverOIDC": .cleverOidc
            case "CloudflareSAML": .cloudflareSaml
            case "CyberArkSAML": .cyberArkSaml
            case "DuoSAML": .duoSaml
            case "EntraIdOIDC": .entraIdOidc
            case "GenericOIDC": .genericOidc
            case "GenericSAML": .genericSaml
            case "GitHubOAuth": .gitHubOAuth
            case "GitLabOAuth": .gitLabOAuth
            case "GoogleOAuth": .googleOAuth
            case "AuthentikOIDC": .authentikOidc
            case "GoogleOIDC": .googleOidc
            case "GoogleSAML": .googleSaml
            case "IntuitOAuth": .intuitOAuth
            case "JumpCloudSAML": .jumpCloudSaml
            case "AuthentikSAML": .authentikSaml
            case "KeycloakOIDC": .keycloakOidc
            case "KeycloakSAML": .keycloakSaml
            case "LastPassSAML": .lastPassSaml
            case "LinkedInOAuth": .linkedInOAuth
            case "LoginGovOidc": .loginGovOidc
            case "MagicLink": .magicLink
            case "MicrosoftOAuth": .microsoftOAuth
            case "MiniOrangeSAML": .miniOrangeSaml
            case "NetIqSAML": .netIqSaml
            case "OktaOIDC": .oktaOidc
            case "OktaSAML": .oktaSaml
            case "OneLoginSAML": .oneLoginSaml
            case "OracleSAML": .oracleSaml
            case "PingFederateSAML": .pingFederateSaml
            case "PingOneSAML": .pingOneSaml
            case "RipplingSAML": .ripplingSaml
            case "SalesforceSAML": .salesforceSaml
            case "ShibbolethGenericSAML": .shibbolethGenericSaml
            case "ShibbolethSAML": .shibbolethSaml
            case "SimpleSamlPhpSAML": .simpleSamlPhpSaml
            case "SalesforceOAuth": .salesforceOAuth
            case "SlackOAuth": .slackOAuth
            case "TestIdp": .testIdp
            case "VercelMarketplaceOAuth": .vercelMarketplaceOAuth
            case "VercelOAuth": .vercelOAuth
            case "VMwareSAML": .vMwareSaml
            case "XeroOAuth": .xeroOAuth
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "Pending"
        case .adfssaml: "ADFSSAML"
        case .adpOidc: "AdpOidc"
        case .appleOAuth: "AppleOAuth"
        case .auth0Migration: "Auth0Migration"
        case .auth0Saml: "Auth0SAML"
        case .azureSaml: "AzureSAML"
        case .bitbucketOAuth: "BitbucketOAuth"
        case .casSaml: "CasSAML"
        case .classLinkSaml: "ClassLinkSAML"
        case .cleverOidc: "CleverOIDC"
        case .cloudflareSaml: "CloudflareSAML"
        case .cyberArkSaml: "CyberArkSAML"
        case .duoSaml: "DuoSAML"
        case .entraIdOidc: "EntraIdOIDC"
        case .genericOidc: "GenericOIDC"
        case .genericSaml: "GenericSAML"
        case .gitHubOAuth: "GitHubOAuth"
        case .gitLabOAuth: "GitLabOAuth"
        case .googleOAuth: "GoogleOAuth"
        case .authentikOidc: "AuthentikOIDC"
        case .googleOidc: "GoogleOIDC"
        case .googleSaml: "GoogleSAML"
        case .intuitOAuth: "IntuitOAuth"
        case .jumpCloudSaml: "JumpCloudSAML"
        case .authentikSaml: "AuthentikSAML"
        case .keycloakOidc: "KeycloakOIDC"
        case .keycloakSaml: "KeycloakSAML"
        case .lastPassSaml: "LastPassSAML"
        case .linkedInOAuth: "LinkedInOAuth"
        case .loginGovOidc: "LoginGovOidc"
        case .magicLink: "MagicLink"
        case .microsoftOAuth: "MicrosoftOAuth"
        case .miniOrangeSaml: "MiniOrangeSAML"
        case .netIqSaml: "NetIqSAML"
        case .oktaOidc: "OktaOIDC"
        case .oktaSaml: "OktaSAML"
        case .oneLoginSaml: "OneLoginSAML"
        case .oracleSaml: "OracleSAML"
        case .pingFederateSaml: "PingFederateSAML"
        case .pingOneSaml: "PingOneSAML"
        case .ripplingSaml: "RipplingSAML"
        case .salesforceSaml: "SalesforceSAML"
        case .shibbolethGenericSaml: "ShibbolethGenericSAML"
        case .shibbolethSaml: "ShibbolethSAML"
        case .simpleSamlPhpSaml: "SimpleSamlPhpSAML"
        case .salesforceOAuth: "SalesforceOAuth"
        case .slackOAuth: "SlackOAuth"
        case .testIdp: "TestIdp"
        case .vercelMarketplaceOAuth: "VercelMarketplaceOAuth"
        case .vercelOAuth: "VercelOAuth"
        case .vMwareSaml: "VMwareSAML"
        case .xeroOAuth: "XeroOAuth"
        case .other(let value): value
        }
    }
}

extension WorkOS.Connection.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "requires_type": .requiresType
            case "draft": .draft
            case "active": .active
            case "validating": .validating
            case "inactive": .inactive
            case "deleting": .deleting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .requiresType: "requires_type"
        case .draft: "draft"
        case .active: "active"
        case .validating: "validating"
        case .inactive: "inactive"
        case .deleting: "deleting"
        case .other(let value): value
        }
    }
}

extension WorkOS.Connection.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "linked": .linked
            case "unlinked": .unlinked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .linked: "linked"
        case .unlinked: "unlinked"
        case .other(let value): value
        }
    }
}

extension WorkOS.Connection.Domains.Object {
    public var description: String { rawValue }
}

extension WorkOS.Connection.Domains {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectionDomain = "connection_domain"
    }
}

extension WorkOS.Connection {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connection
    }
}

extension WorkOS.Connection {
    public enum ConnectionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case adfssaml
        case adpOidc
        case appleOAuth
        case auth0Migration
        case auth0Saml
        case azureSaml
        case bitbucketOAuth
        case casSaml
        case classLinkSaml
        case cleverOidc
        case cloudflareSaml
        case cyberArkSaml
        case duoSaml
        case entraIdOidc
        case genericOidc
        case genericSaml
        case gitHubOAuth
        case gitLabOAuth
        case googleOAuth
        case authentikOidc
        case googleOidc
        case googleSaml
        case intuitOAuth
        case jumpCloudSaml
        case authentikSaml
        case keycloakOidc
        case keycloakSaml
        case lastPassSaml
        case linkedInOAuth
        case loginGovOidc
        case magicLink
        case microsoftOAuth
        case miniOrangeSaml
        case netIqSaml
        case oktaOidc
        case oktaSaml
        case oneLoginSaml
        case oracleSaml
        case pingFederateSaml
        case pingOneSaml
        case ripplingSaml
        case salesforceSaml
        case shibbolethGenericSaml
        case shibbolethSaml
        case simpleSamlPhpSaml
        case salesforceOAuth
        case slackOAuth
        case testIdp
        case vercelMarketplaceOAuth
        case vercelOAuth
        case vMwareSaml
        case xeroOAuth
        case other(String)
    }
}

extension WorkOS.Connection {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case requiresType
        case draft
        case active
        case validating
        case inactive
        case deleting
        case other(String)
    }
}

extension WorkOS.Connection {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case linked
        case unlinked
        case other(String)
    }
}

extension WorkOS.Connection {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domains: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let object: WorkOS.Connection.Domains.Object
        public var domain: String

        public init(id: String, domain: String) {
            self.id = id
            self.domain = domain
            self.object = .connectionDomain
        }

        private init(id: String, object: WorkOS.Connection.Domains.Object, domain: String) {
            self.id = id
            self.object = object
            self.domain = domain
        }
    }
}
