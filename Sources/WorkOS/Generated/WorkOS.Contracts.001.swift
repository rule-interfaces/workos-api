public import HTTP
public import HTTP_Router_Interface
public import Interface
public import WorkOS_Contracts_1
public import WorkOS_Contracts_2
public import WorkOS_Contracts_3
public import WorkOS_Contracts_4

extension WorkOSContracts {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct API: API.Interface, Sendable {
        public protocol Interface {
            var agents: WorkOSContracts1.Agents { get }
            var apiKeys: WorkOSContracts1.ApiKeys { get }
            var auditLogs: WorkOSContracts1.AuditLogs { get }
            var auth: WorkOSContracts1.Auth { get }
            var authkit: WorkOSContracts1.Authkit { get }
            var authorization: WorkOSContracts1.Authorization { get }
            var client: WorkOSContracts1.Client { get }
            var connect: WorkOSContracts1.Connect { get }
            var connections: WorkOSContracts1.Connections { get }
            var dataIntegrations: WorkOSContracts2.DataIntegrations { get }
            var directories: WorkOSContracts2.Directories { get }
            var directoryGroups: WorkOSContracts2.DirectoryGroups { get }
            var directoryUsers: WorkOSContracts2.DirectoryUsers { get }
            var events: WorkOSContracts2.Events { get }
            var featureFlags: WorkOSContracts2.FeatureFlags { get }
            var organizationDomains: WorkOSContracts2.OrganizationDomains { get }
            var organizations: WorkOSContracts2.Organizations { get }
            var platform: WorkOSContracts2.Platform { get }
            var portal: WorkOSContracts2.Portal { get }
            var protectedResources: WorkOSContracts2.ProtectedResources { get }
            var radar: WorkOSContracts2.Radar { get }
            var sso: WorkOSContracts2.Sso { get }
            var userManagement: WorkOSContracts3.UserManagement { get }
            var vault: WorkOSContracts3.Vault { get }
            var webhookEndpoints: WorkOSContracts3.WebhookEndpoints { get }
            var widgets: WorkOSContracts4.Widgets { get }
        }
    }
}

extension WorkOSContracts.API: HTTP.Interface {}

extension WorkOSContracts.API {
    public typealias Agents = WorkOSContracts1.Agents
}

extension WorkOSContracts.API {
    public typealias ApiKeys = WorkOSContracts1.ApiKeys
}

extension WorkOSContracts.API {
    public typealias AuditLogs = WorkOSContracts1.AuditLogs
}

extension WorkOSContracts.API {
    public typealias Auth = WorkOSContracts1.Auth
}

extension WorkOSContracts.API {
    public typealias Authkit = WorkOSContracts1.Authkit
}

extension WorkOSContracts.API {
    public typealias Authorization = WorkOSContracts1.Authorization
}

extension WorkOSContracts.API {
    public typealias Client = WorkOSContracts1.Client
}

extension WorkOSContracts.API {
    public typealias Connect = WorkOSContracts1.Connect
}

extension WorkOSContracts.API {
    public typealias Connections = WorkOSContracts1.Connections
}

extension WorkOSContracts.API {
    public typealias DataIntegrations = WorkOSContracts2.DataIntegrations
}

extension WorkOSContracts.API {
    public typealias Directories = WorkOSContracts2.Directories
}

extension WorkOSContracts.API {
    public typealias DirectoryGroups = WorkOSContracts2.DirectoryGroups
}

extension WorkOSContracts.API {
    public typealias DirectoryUsers = WorkOSContracts2.DirectoryUsers
}

extension WorkOSContracts.API {
    public typealias Events = WorkOSContracts2.Events
}

extension WorkOSContracts.API {
    public typealias FeatureFlags = WorkOSContracts2.FeatureFlags
}

extension WorkOSContracts.API {
    public typealias OrganizationDomains = WorkOSContracts2.OrganizationDomains
}

extension WorkOSContracts.API {
    public typealias Organizations = WorkOSContracts2.Organizations
}

extension WorkOSContracts.API {
    public typealias Platform = WorkOSContracts2.Platform
}

extension WorkOSContracts.API {
    public typealias Portal = WorkOSContracts2.Portal
}

extension WorkOSContracts.API {
    public typealias ProtectedResources = WorkOSContracts2.ProtectedResources
}

extension WorkOSContracts.API {
    public typealias Radar = WorkOSContracts2.Radar
}

extension WorkOSContracts.API {
    public typealias Sso = WorkOSContracts2.Sso
}

extension WorkOSContracts.API {
    public typealias UserManagement = WorkOSContracts3.UserManagement
}

extension WorkOSContracts.API {
    public typealias Vault = WorkOSContracts3.Vault
}

extension WorkOSContracts.API {
    public typealias WebhookEndpoints = WorkOSContracts3.WebhookEndpoints
}

extension WorkOSContracts.API {
    public typealias Widgets = WorkOSContracts4.Widgets
}
