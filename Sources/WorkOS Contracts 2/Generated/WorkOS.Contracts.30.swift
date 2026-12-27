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

extension WorkOSContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Organizations: Organizations.Interface, Sendable {
        public protocol Interface {
            var externalId: WorkOSContracts2.Organizations.ExternalId { get }
            var auditLogConfiguration: WorkOSContracts2.Organizations.AuditLogConfiguration { get }
            var auditLogsRetention: WorkOSContracts2.Organizations.AuditLogsRetention { get }
            var apiKeys: WorkOSContracts2.Organizations.ApiKeys { get }
            var dataIntegrationConfigurations: WorkOSContracts2.Organizations.DataIntegrationConfigurations { get }
            var featureFlags: WorkOSContracts2.Organizations.FeatureFlags { get }
            var groups: WorkOSContracts2.Organizations.Groups { get }
            var authorizedApplications: WorkOSContracts2.Organizations.AuthorizedApplications { get }
            var connectedAccounts: WorkOSContracts2.Organizations.ConnectedAccounts { get }
            var dataProviders: WorkOSContracts2.Organizations.DataProviders { get }
            var issuerTrusts: WorkOSContracts2.Organizations.IssuerTrusts { get }
            var itContacts: WorkOSContracts2.Organizations.ItContacts { get }
            func list(_ query: WorkOSContracts2.Organizations.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOS.OrganizationList
            func create(_ request: WorkOSContracts2.Organizations.Request.Create) async throws(WorkOS.Failure) -> WorkOS.Organization
            func get(id: String) async throws(WorkOS.Failure) -> WorkOS.Organization
            func update(id: String, _ request: WorkOSContracts2.Organizations.Request.Update) async throws(WorkOS.Failure) -> WorkOS.Organization
            func delete(id: String) async throws(WorkOS.Failure) -> HTTP.Reply.Message<HTTP.Reply.Nothing, HTTP.Reply.Nothing>
        }
    }
}

extension WorkOSContracts2.Organizations: HTTP.Interface {}

extension WorkOSContracts2.Organizations.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "organizations"
        HTTP.Query.form(WorkOSContracts2.Organizations.Request.ListQuery.self)
    }
}

extension WorkOSContracts2.Organizations.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "organizations"
        HTTP.Body.json(WorkOSContracts2.Organizations.Request.Create.self)
    }
}

extension WorkOSContracts2.Organizations.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "organizations"
        \.id
    }
}

extension WorkOSContracts2.Organizations.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .put
        "organizations"
        \.id
        HTTP.Body.json(WorkOSContracts2.Organizations.Request.Update.self)
    }
}

extension WorkOSContracts2.Organizations.Delete: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "organizations"
        \.id
    }

    public static var reply: HTTP.Reply.Answer<HTTP.Reply.Parts<HTTP.Reply.Nothing, HTTP.Reply.Nothing>, WorkOS.Failure.Refusal> {
        .init(HTTP.Reply.Parts(HTTP.Reply.Nothing(), HTTP.Reply.Nothing()), or: WorkOS.Failure.refusal)
    }
}

extension WorkOSContracts2.Organizations {
    public enum Request {}
}

extension WorkOSContracts2.Organizations.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts2.Organizations.Request.ListQuery.Order?
        public var domains: WorkOS.Joined<String>?
        public var search: String?

        public init(
            before: String? = nil,
            after: String? = nil,
            limit: Int64? = nil,
            order: WorkOSContracts2.Organizations.Request.ListQuery.Order? = nil,
            domains: WorkOS.Joined<String>? = nil,
            search: String? = nil
        ) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
            self.domains = domains
            self.search = search
        }
    }
}

extension WorkOSContracts2.Organizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var allowProfilesOutsideOrganization: Bool?
        public var domains: [String]?
        public var domainData: [WorkOS.OrganizationDomainData]?
        public var metadata: [String: String]?
        public var externalId: String?

        public init(
            name: String,
            allowProfilesOutsideOrganization: Bool? = nil,
            domains: [String]? = nil,
            domainData: [WorkOS.OrganizationDomainData]? = nil,
            metadata: [String: String]? = nil,
            externalId: String? = nil
        ) {
            self.name = name
            self.allowProfilesOutsideOrganization = allowProfilesOutsideOrganization
            self.domains = domains
            self.domainData = domainData
            self.metadata = metadata
            self.externalId = externalId
        }
    }
}

extension WorkOSContracts2.Organizations.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var allowProfilesOutsideOrganization: Bool?
        public var domains: [String]?
        public var domainData: [WorkOS.OrganizationDomainData]?
        public var stripeCustomerId: String?
        public var metadata: [String: String]?
        public var externalId: String?

        public init(
            name: String? = nil,
            allowProfilesOutsideOrganization: Bool? = nil,
            domains: [String]? = nil,
            domainData: [WorkOS.OrganizationDomainData]? = nil,
            stripeCustomerId: String? = nil,
            metadata: [String: String]? = nil,
            externalId: String? = nil
        ) {
            self.name = name
            self.allowProfilesOutsideOrganization = allowProfilesOutsideOrganization
            self.domains = domains
            self.domainData = domainData
            self.stripeCustomerId = stripeCustomerId
            self.metadata = metadata
            self.externalId = externalId
        }
    }
}

extension WorkOSContracts2.Organizations.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts2.Organizations.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}
