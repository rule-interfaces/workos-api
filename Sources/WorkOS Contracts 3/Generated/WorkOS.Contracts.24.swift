public import HTTP
import HTTP_Router
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts3.UserManagement.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Identities: Identities.Interface, Sendable {
        public protocol Interface {
            func get(provider: String, idpId: String) async throws(WorkOS.Failure) -> WorkOS.User
            func list(id: String) async throws(WorkOS.Failure) -> [WorkOSContracts3.UserManagement.Users.Identities.Reply.List]
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.Identities: HTTP.Interface {}

extension WorkOSContracts3.UserManagement.Users.Identities.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user_management/users/identities"
        \.provider
        \.idpId
    }
}

extension WorkOSContracts3.UserManagement.Users.Identities.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("user_management/users/external_id/{}")
        "user_management/users"
        \.id
        "identities"
    }
}

extension WorkOSContracts3.UserManagement.Users.Identities {
    public enum Reply {}
}

extension WorkOSContracts3.UserManagement.Users.Identities.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct List: Hashable, Sendable, JSON.Coded {
        public var idpId: String
        public let type: WorkOSContracts3.UserManagement.Users.Identities.Reply.List.TypeValue
        public var provider: WorkOSContracts3.UserManagement.Users.Identities.Reply.List.Provider

        public init(idpId: String, provider: WorkOSContracts3.UserManagement.Users.Identities.Reply.List.Provider) {
            self.idpId = idpId
            self.provider = provider
            self.type = .oAuth
        }

        private init(idpId: String, type: WorkOSContracts3.UserManagement.Users.Identities.Reply.List.TypeValue, provider: WorkOSContracts3.UserManagement.Users.Identities.Reply.List.Provider) {
            self.idpId = idpId
            self.type = type
            self.provider = provider
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.Identities.Reply.List.TypeValue {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.Users.Identities.Reply.List.Provider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AppleOAuth": .appleOAuth
            case "BitbucketOAuth": .bitbucketOAuth
            case "GithubOAuth": .githubOAuth
            case "GitLabOAuth": .gitLabOAuth
            case "GoogleOAuth": .googleOAuth
            case "IntuitOAuth": .intuitOAuth
            case "LinkedInOAuth": .linkedInOAuth
            case "MicrosoftOAuth": .microsoftOAuth
            case "SalesforceOAuth": .salesforceOAuth
            case "SlackOAuth": .slackOAuth
            case "VercelMarketplaceOAuth": .vercelMarketplaceOAuth
            case "VercelOAuth": .vercelOAuth
            case "XeroOAuth": .xeroOAuth
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .appleOAuth: "AppleOAuth"
        case .bitbucketOAuth: "BitbucketOAuth"
        case .githubOAuth: "GithubOAuth"
        case .gitLabOAuth: "GitLabOAuth"
        case .googleOAuth: "GoogleOAuth"
        case .intuitOAuth: "IntuitOAuth"
        case .linkedInOAuth: "LinkedInOAuth"
        case .microsoftOAuth: "MicrosoftOAuth"
        case .salesforceOAuth: "SalesforceOAuth"
        case .slackOAuth: "SlackOAuth"
        case .vercelMarketplaceOAuth: "VercelMarketplaceOAuth"
        case .vercelOAuth: "VercelOAuth"
        case .xeroOAuth: "XeroOAuth"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.Identities.Reply.List {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oAuth = "OAuth"
    }
}

extension WorkOSContracts3.UserManagement.Users.Identities.Reply.List {
    public enum Provider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case appleOAuth
        case bitbucketOAuth
        case githubOAuth
        case gitLabOAuth
        case googleOAuth
        case intuitOAuth
        case linkedInOAuth
        case microsoftOAuth
        case salesforceOAuth
        case slackOAuth
        case vercelMarketplaceOAuth
        case vercelOAuth
        case xeroOAuth
        case other(String)
    }
}
