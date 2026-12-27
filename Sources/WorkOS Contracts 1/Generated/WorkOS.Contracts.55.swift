public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import HTTP_Router_Reply
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Connections: Connections.Interface, Sendable {
        public protocol Interface {
            var samlIdpSigningCerts: WorkOSContracts1.Connections.SamlIdpSigningCerts { get }
            var samlSpEncryptionCerts: WorkOSContracts1.Connections.SamlSpEncryptionCerts { get }
            var samlSpSigningCert: WorkOSContracts1.Connections.SamlSpSigningCert { get }
            func list(_ query: WorkOSContracts1.Connections.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOS.ConnectionList
            func create(_ request: WorkOSContracts1.Connections.Request.Create) async throws(WorkOS.Failure) -> WorkOS.Connection
            func get(id: String) async throws(WorkOS.Failure) -> WorkOS.Connection
            func update(id: String, _ request: WorkOSContracts1.Connections.Request.Update) async throws(WorkOS.Failure) -> WorkOS.Connection
            func delete(id: String) async throws(WorkOS.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
        }
    }
}

extension WorkOSContracts1.Connections: HTTP.Interface {}

extension WorkOSContracts1.Connections.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "connections"
        HTTP.Query.form(WorkOSContracts1.Connections.Request.ListQuery.self)
    }
}

extension WorkOSContracts1.Connections.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "connections"
        HTTP.Body.json(WorkOSContracts1.Connections.Request.Create.self)
    }
}

extension WorkOSContracts1.Connections.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "connections"
        \.id
    }
}

extension WorkOSContracts1.Connections.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "connections"
        \.id
        HTTP.Body.json(WorkOSContracts1.Connections.Request.Update.self)
    }
}

extension WorkOSContracts1.Connections.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "connections"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, WorkOS.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing()), or: WorkOS.Failure.refusal)
    }
}

extension WorkOSContracts1.Connections {
    public enum Request {}
}

extension WorkOSContracts1.Connections.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts1.Connections.Request.ListQuery.Order?
        public var connectionType: WorkOSContracts1.Connections.Request.ListQuery.ConnectionType?
        public var domain: String?
        public var organizationId: String?
        public var search: String?
        public var state: WorkOSContracts1.Connections.Request.ListQuery.State?

        public init(
            before: String? = nil,
            after: String? = nil,
            limit: Int64? = nil,
            order: WorkOSContracts1.Connections.Request.ListQuery.Order? = nil,
            connectionType: WorkOSContracts1.Connections.Request.ListQuery.ConnectionType? = nil,
            domain: String? = nil,
            organizationId: String? = nil,
            search: String? = nil,
            state: WorkOSContracts1.Connections.Request.ListQuery.State? = nil
        ) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
            self.connectionType = connectionType
            self.domain = domain
            self.organizationId = organizationId
            self.search = search
            self.state = state
        }
    }
}

extension WorkOSContracts1.Connections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var organizationId: String
        public var name: String?
        public var externalId: String?
        public var connectionType: String?
        public var attributeMaps: WorkOS.CreateConnectionAttributeMaps?
        public var samlOptions: WorkOS.CreateConnectionSamlOptions?
        public var oidcOptions: WorkOS.CreateConnectionOidcOptions?

        public init(
            organizationId: String,
            name: String? = nil,
            externalId: String? = nil,
            connectionType: String? = nil,
            attributeMaps: WorkOS.CreateConnectionAttributeMaps? = nil,
            samlOptions: WorkOS.CreateConnectionSamlOptions? = nil,
            oidcOptions: WorkOS.CreateConnectionOidcOptions? = nil
        ) {
            self.organizationId = organizationId
            self.name = name
            self.externalId = externalId
            self.connectionType = connectionType
            self.attributeMaps = attributeMaps
            self.samlOptions = samlOptions
            self.oidcOptions = oidcOptions
        }
    }
}

extension WorkOSContracts1.Connections.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var externalId: String?
        public var connectionType: String?
        public var attributeMaps: WorkOS.PatchConnectionAttributeMaps?
        public var samlOptions: WorkOS.PatchConnectionSamlOptions?
        public var oidcOptions: WorkOS.PatchConnectionOidcOptions?

        public init(
            name: String? = nil,
            externalId: String? = nil,
            connectionType: String? = nil,
            attributeMaps: WorkOS.PatchConnectionAttributeMaps? = nil,
            samlOptions: WorkOS.PatchConnectionSamlOptions? = nil,
            oidcOptions: WorkOS.PatchConnectionOidcOptions? = nil
        ) {
            self.name = name
            self.externalId = externalId
            self.connectionType = connectionType
            self.attributeMaps = attributeMaps
            self.samlOptions = samlOptions
            self.oidcOptions = oidcOptions
        }
    }
}

extension WorkOSContracts1.Connections.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Connections.Request.ListQuery.ConnectionType {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Connections.Request.ListQuery.State {
    public var description: String { rawValue }
}

extension WorkOSContracts1.Connections.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}

extension WorkOSContracts1.Connections.Request.ListQuery {
    public enum ConnectionType: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case adfssaml = "ADFSSAML"
        case adpOidc = "AdpOidc"
        case appleOAuth = "AppleOAuth"
        case auth0Saml = "Auth0SAML"
        case azureSaml = "AzureSAML"
        case bitbucketOAuth = "BitbucketOAuth"
        case casSaml = "CasSAML"
        case cloudflareSaml = "CloudflareSAML"
        case classLinkSaml = "ClassLinkSAML"
        case cleverOidc = "CleverOIDC"
        case cyberArkSaml = "CyberArkSAML"
        case duoSaml = "DuoSAML"
        case entraIdOidc = "EntraIdOIDC"
        case genericOidc = "GenericOIDC"
        case genericSaml = "GenericSAML"
        case githubOAuth = "GithubOAuth"
        case gitLabOAuth = "GitLabOAuth"
        case googleOAuth = "GoogleOAuth"
        case authentikOidc = "AuthentikOIDC"
        case googleOidc = "GoogleOIDC"
        case googleSaml = "GoogleSAML"
        case intuitOAuth = "IntuitOAuth"
        case jumpCloudSaml = "JumpCloudSAML"
        case authentikSaml = "AuthentikSAML"
        case keycloakOidc = "KeycloakOIDC"
        case keycloakSaml = "KeycloakSAML"
        case lastPassSaml = "LastPassSAML"
        case linkedInOAuth = "LinkedInOAuth"
        case loginGovOidc = "LoginGovOidc"
        case magicLink = "MagicLink"
        case microsoftOAuth = "MicrosoftOAuth"
        case miniOrangeSaml = "MiniOrangeSAML"
        case netIqSaml = "NetIqSAML"
        case oktaOidc = "OktaOIDC"
        case oktaSaml = "OktaSAML"
        case oneLoginSaml = "OneLoginSAML"
        case oracleSaml = "OracleSAML"
        case pingFederateSaml = "PingFederateSAML"
        case pingOneSaml = "PingOneSAML"
        case ripplingSaml = "RipplingSAML"
        case salesforceSaml = "SalesforceSAML"
        case shibbolethGenericSaml = "ShibbolethGenericSAML"
        case shibbolethSaml = "ShibbolethSAML"
        case simpleSamlPhpSaml = "SimpleSamlPhpSAML"
        case salesforceOAuth = "SalesforceOAuth"
        case slackOAuth = "SlackOAuth"
        case vercelMarketplaceOAuth = "VercelMarketplaceOAuth"
        case vercelOAuth = "VercelOAuth"
        case vMwareSaml = "VMwareSAML"
        case xeroOAuth = "XeroOAuth"
    }
}

extension WorkOSContracts1.Connections.Request.ListQuery {
    public enum State: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case active
        case inactive
        case validating
    }
}
