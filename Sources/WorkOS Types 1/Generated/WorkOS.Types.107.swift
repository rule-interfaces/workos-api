public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Profile: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Profile.Object
        public var id: String
        public var connectionId: String
        public var connectionType: WorkOS.Profile.ConnectionType
        public var idpId: String
        public var email: String
        public var rawAttributes: JSON
        public var organizationId: String?
        public var firstName: String?
        public var lastName: String?
        public var name: String?
        public var role: WorkOS.SlimRole?
        public var roles: [WorkOS.SlimRole]?
        public var groups: [String]?
        public var customAttributes: JSON?

        public init(
            id: String,
            connectionId: String,
            connectionType: WorkOS.Profile.ConnectionType,
            idpId: String,
            email: String,
            rawAttributes: JSON,
            organizationId: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            name: String? = nil,
            role: WorkOS.SlimRole? = nil,
            roles: [WorkOS.SlimRole]? = nil,
            groups: [String]? = nil,
            customAttributes: JSON? = nil
        ) {
            self.id = id
            self.connectionId = connectionId
            self.connectionType = connectionType
            self.idpId = idpId
            self.email = email
            self.rawAttributes = rawAttributes
            self.organizationId = organizationId
            self.firstName = firstName
            self.lastName = lastName
            self.name = name
            self.role = role
            self.roles = roles
            self.groups = groups
            self.customAttributes = customAttributes
            self.object = .profile
        }

        private init(
            object: WorkOS.Profile.Object,
            id: String,
            connectionId: String,
            connectionType: WorkOS.Profile.ConnectionType,
            idpId: String,
            email: String,
            rawAttributes: JSON,
            organizationId: String?,
            firstName: String?,
            lastName: String?,
            name: String?,
            role: WorkOS.SlimRole?,
            roles: [WorkOS.SlimRole]?,
            groups: [String]?,
            customAttributes: JSON?
        ) {
            self.object = object
            self.id = id
            self.connectionId = connectionId
            self.connectionType = connectionType
            self.idpId = idpId
            self.email = email
            self.rawAttributes = rawAttributes
            self.organizationId = organizationId
            self.firstName = firstName
            self.lastName = lastName
            self.name = name
            self.role = role
            self.roles = roles
            self.groups = groups
            self.customAttributes = customAttributes
        }
    }
}

extension WorkOS.Profile.Object {
    public var description: String { rawValue }
}

extension WorkOS.Profile.ConnectionType {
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

extension WorkOS.Profile {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case profile
    }
}

extension WorkOS.Profile {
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
