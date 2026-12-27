public import Form
public import Form_Macros
public import HTTP
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct WebhookEndpoints: WebhookEndpoints.Interface, Sendable {
        public protocol Interface {
            func list(_ query: WorkOSContracts3.WebhookEndpoints.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOS.WebhookEndpointList
            func create(_ request: WorkOSContracts3.WebhookEndpoints.Request.Create) async throws(WorkOS.Failure) -> WorkOS.WebhookEndpoint
            func get(id: String) async throws(WorkOS.Failure) -> WorkOS.WebhookEndpoint
            func update(id: String, _ request: WorkOSContracts3.WebhookEndpoints.Request.Update) async throws(WorkOS.Failure) -> WorkOS.WebhookEndpoint
            func delete(id: String) async throws(WorkOS.Failure)
        }
    }
}

extension WorkOSContracts3.WebhookEndpoints: HTTP.Interface {}

extension WorkOSContracts3.WebhookEndpoints.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "webhook_endpoints"
        HTTP.Query.form(WorkOSContracts3.WebhookEndpoints.Request.ListQuery.self)
    }
}

extension WorkOSContracts3.WebhookEndpoints.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "webhook_endpoints"
        HTTP.Body.json(WorkOSContracts3.WebhookEndpoints.Request.Create.self)
    }
}

extension WorkOSContracts3.WebhookEndpoints.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "webhook_endpoints"
        \.id
    }
}

extension WorkOSContracts3.WebhookEndpoints.Update: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .patch
        "webhook_endpoints"
        \.id
        HTTP.Body.json(WorkOSContracts3.WebhookEndpoints.Request.Update.self)
    }
}

extension WorkOSContracts3.WebhookEndpoints.Delete: HTTP.Acknowledged {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .delete
        "webhook_endpoints"
        \.id
    }
}

extension WorkOSContracts3.WebhookEndpoints {
    public enum Request {}
}

extension WorkOSContracts3.WebhookEndpoints.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var before: String?
        public var after: String?
        public var limit: Int64?
        public var order: WorkOSContracts3.WebhookEndpoints.Request.ListQuery.Order?

        public init(before: String? = nil, after: String? = nil, limit: Int64? = nil, order: WorkOSContracts3.WebhookEndpoints.Request.ListQuery.Order? = nil) {
            self.before = before
            self.after = after
            self.limit = limit
            self.order = order
        }
    }
}

extension WorkOSContracts3.WebhookEndpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var endpointUrl: String
        public var events: [WorkOSContracts3.WebhookEndpoints.Request.Create.Events]

        public init(endpointUrl: String, events: [WorkOSContracts3.WebhookEndpoints.Request.Create.Events]) {
            self.endpointUrl = endpointUrl
            self.events = events
        }
    }
}

extension WorkOSContracts3.WebhookEndpoints.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Update: Hashable, Sendable, JSON.Coded {
        public var endpointUrl: String?
        public var status: WorkOSContracts3.WebhookEndpoints.Request.Update.Status?
        public var events: [WorkOSContracts3.WebhookEndpoints.Request.Update.Events]?

        public init(endpointUrl: String? = nil, status: WorkOSContracts3.WebhookEndpoints.Request.Update.Status? = nil, events: [WorkOSContracts3.WebhookEndpoints.Request.Update.Events]? = nil) {
            self.endpointUrl = endpointUrl
            self.status = status
            self.events = events
        }
    }
}

extension WorkOSContracts3.WebhookEndpoints.Request.ListQuery.Order {
    public var description: String { rawValue }
}

extension WorkOSContracts3.WebhookEndpoints.Request.ListQuery {
    public enum Order: String, Hashable, Sendable, Form.Coded, CustomStringConvertible {
        case normal
        case desc
        case asc
    }
}

extension WorkOSContracts3.WebhookEndpoints.Request.Create.Events {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "agent.blueprint.created": .agentBlueprintCreated
            case "agent.blueprint.deleted": .agentBlueprintDeleted
            case "agent.blueprint.updated": .agentBlueprintUpdated
            case "agent.identity.deleted": .agentIdentityDeleted
            case "agent.identity.merged": .agentIdentityMerged
            case "agent.instance.created": .agentInstanceCreated
            case "agent.instance.deleted": .agentInstanceDeleted
            case "agent.instance.session.created": .agentInstanceSessionCreated
            case "agent.instance.session.revoked": .agentInstanceSessionRevoked
            case "agent.registration.created": .agentRegistrationCreated
            case "agent.registration.claim.attempt.created": .agentRegistrationClaimAttemptCreated
            case "agent.registration.claim.completed": .agentRegistrationClaimCompleted
            case "agent.registration.credential.issued": .agentRegistrationCredentialIssued
            case "agent.registration.deleted": .agentRegistrationDeleted
            case "agent.registration.refreshed": .agentRegistrationRefreshed
            case "agent.registration.expired": .agentRegistrationExpired
            case "agent.registration.organization.switched": .agentRegistrationOrganizationSwitched
            case "agent.registration.revoked": .agentRegistrationRevoked
            case "authentication.email_verification_succeeded": .authenticationEmailVerificationSucceeded
            case "authentication.magic_auth_failed": .authenticationMagicAuthFailed
            case "authentication.magic_auth_succeeded": .authenticationMagicAuthSucceeded
            case "authentication.mfa_succeeded": .authenticationMfaSucceeded
            case "authentication.oauth_failed": .authenticationOauthFailed
            case "authentication.oauth_succeeded": .authenticationOauthSucceeded
            case "authentication.password_failed": .authenticationPasswordFailed
            case "authentication.password_succeeded": .authenticationPasswordSucceeded
            case "authentication.passkey_failed": .authenticationPasskeyFailed
            case "authentication.passkey_succeeded": .authenticationPasskeySucceeded
            case "authentication.sso_failed": .authenticationSsoFailed
            case "authentication.sso_started": .authenticationSsoStarted
            case "authentication.sso_succeeded": .authenticationSsoSucceeded
            case "authentication.sso_timed_out": .authenticationSsoTimedOut
            case "radar.challenge_created": .radarChallengeCreated
            case "authentication.radar_risk_detected": .authenticationRadarRiskDetected
            case "authentication.reauthentication_succeeded": .authenticationReauthenticationSucceeded
            case "authentication_factor.created": .authenticationFactorCreated
            case "authentication_factor.deleted": .authenticationFactorDeleted
            case "authentication_factor.verified": .authenticationFactorVerified
            case "api_key.created": .apiKeyCreated
            case "api_key.revoked": .apiKeyRevoked
            case "api_key.updated": .apiKeyUpdated
            case "application.token_exchange_failed": .applicationTokenExchangeFailed
            case "application.token_exchange_succeeded": .applicationTokenExchangeSucceeded
            case "connection.activated": .connectionActivated
            case "connection.deactivated": .connectionDeactivated
            case "connection.saml_certificate_renewal_required": .connectionSamlCertificateRenewalRequired
            case "connection.saml_certificate_renewed": .connectionSamlCertificateRenewed
            case "connection.saml_certificate_replaced": .connectionSamlCertificateReplaced
            case "connection.saml_certificate_retired": .connectionSamlCertificateRetired
            case "connection.deleted": .connectionDeleted
            case "dsync.activated": .dsyncActivated
            case "dsync.deleted": .dsyncDeleted
            case "dsync.group.created": .dsyncGroupCreated
            case "dsync.group.deleted": .dsyncGroupDeleted
            case "dsync.group.updated": .dsyncGroupUpdated
            case "dsync.group.user_added": .dsyncGroupUserAdded
            case "dsync.group.user_removed": .dsyncGroupUserRemoved
            case "dsync.user.created": .dsyncUserCreated
            case "dsync.user.deleted": .dsyncUserDeleted
            case "dsync.user.updated": .dsyncUserUpdated
            case "email_verification.created": .emailVerificationCreated
            case "group.created": .groupCreated
            case "group.deleted": .groupDeleted
            case "group.member_added": .groupMemberAdded
            case "group.member_removed": .groupMemberRemoved
            case "group.updated": .groupUpdated
            case "flag.created": .flagCreated
            case "flag.deleted": .flagDeleted
            case "flag.updated": .flagUpdated
            case "flag.rule_updated": .flagRuleUpdated
            case "feature_flags.flag.created": .featureFlagsFlagCreated
            case "feature_flags.flag.updated": .featureFlagsFlagUpdated
            case "feature_flags.flag.deleted": .featureFlagsFlagDeleted
            case "feature_flags.flag_rule.created": .featureFlagsFlagRuleCreated
            case "feature_flags.flag_rule.updated": .featureFlagsFlagRuleUpdated
            case "feature_flags.flag_target.created": .featureFlagsFlagTargetCreated
            case "feature_flags.flag_rule.deleted": .featureFlagsFlagRuleDeleted
            case "feature_flags.flag_target.deleted": .featureFlagsFlagTargetDeleted
            case "invitation.accepted": .invitationAccepted
            case "invitation.created": .invitationCreated
            case "invitation.resent": .invitationResent
            case "invitation.revoked": .invitationRevoked
            case "issuer_trust.created": .issuerTrustCreated
            case "issuer_trust.deleted": .issuerTrustDeleted
            case "issuer_trust.updated": .issuerTrustUpdated
            case "magic_auth.created": .magicAuthCreated
            case "organization.created": .organizationCreated
            case "organization.deleted": .organizationDeleted
            case "organization.updated": .organizationUpdated
            case "organization_domain.created": .organizationDomainCreated
            case "organization_domain.deleted": .organizationDomainDeleted
            case "organization_domain.updated": .organizationDomainUpdated
            case "organization_domain.verified": .organizationDomainVerified
            case "organization_domain.verification_failed": .organizationDomainVerificationFailed
            case "password_reset.created": .passwordResetCreated
            case "password_reset.succeeded": .passwordResetSucceeded
            case "user.created": .userCreated
            case "user.updated": .userUpdated
            case "user.deleted": .userDeleted
            case "organization_membership.created": .organizationMembershipCreated
            case "organization_membership.deleted": .organizationMembershipDeleted
            case "organization_membership.updated": .organizationMembershipUpdated
            case "role.created": .roleCreated
            case "role.deleted": .roleDeleted
            case "role.updated": .roleUpdated
            case "organization_role.created": .organizationRoleCreated
            case "organization_role.deleted": .organizationRoleDeleted
            case "organization_role.updated": .organizationRoleUpdated
            case "permission.created": .permissionCreated
            case "permission.deleted": .permissionDeleted
            case "permission.updated": .permissionUpdated
            case "pipes.account_connection.add_failed": .pipesAccountConnectionAddFailed
            case "pipes.account_connection.connected": .pipesAccountConnectionConnected
            case "pipes.account_connection.connection_failed": .pipesAccountConnectionConnectionFailed
            case "pipes.account_connection.disconnected": .pipesAccountConnectionDisconnected
            case "pipes.account_connection.reauthorization_needed": .pipesAccountConnectionReauthorizationNeeded
            case "pipes.connected_account.connected": .pipesConnectedAccountConnected
            case "pipes.connected_account.connection_failed": .pipesConnectedAccountConnectionFailed
            case "pipes.connected_account.disconnected": .pipesConnectedAccountDisconnected
            case "pipes.connected_account.reauthorization_needed": .pipesConnectedAccountReauthorizationNeeded
            case "protected_resource.created": .protectedResourceCreated
            case "protected_resource.deleted": .protectedResourceDeleted
            case "protected_resource.updated": .protectedResourceUpdated
            case "session.created": .sessionCreated
            case "session.revoked": .sessionRevoked
            case "waitlist_user.approved": .waitlistUserApproved
            case "waitlist_user.created": .waitlistUserCreated
            case "waitlist_user.denied": .waitlistUserDenied
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .agentBlueprintCreated: "agent.blueprint.created"
        case .agentBlueprintDeleted: "agent.blueprint.deleted"
        case .agentBlueprintUpdated: "agent.blueprint.updated"
        case .agentIdentityDeleted: "agent.identity.deleted"
        case .agentIdentityMerged: "agent.identity.merged"
        case .agentInstanceCreated: "agent.instance.created"
        case .agentInstanceDeleted: "agent.instance.deleted"
        case .agentInstanceSessionCreated: "agent.instance.session.created"
        case .agentInstanceSessionRevoked: "agent.instance.session.revoked"
        case .agentRegistrationCreated: "agent.registration.created"
        case .agentRegistrationClaimAttemptCreated: "agent.registration.claim.attempt.created"
        case .agentRegistrationClaimCompleted: "agent.registration.claim.completed"
        case .agentRegistrationCredentialIssued: "agent.registration.credential.issued"
        case .agentRegistrationDeleted: "agent.registration.deleted"
        case .agentRegistrationRefreshed: "agent.registration.refreshed"
        case .agentRegistrationExpired: "agent.registration.expired"
        case .agentRegistrationOrganizationSwitched: "agent.registration.organization.switched"
        case .agentRegistrationRevoked: "agent.registration.revoked"
        case .authenticationEmailVerificationSucceeded: "authentication.email_verification_succeeded"
        case .authenticationMagicAuthFailed: "authentication.magic_auth_failed"
        case .authenticationMagicAuthSucceeded: "authentication.magic_auth_succeeded"
        case .authenticationMfaSucceeded: "authentication.mfa_succeeded"
        case .authenticationOauthFailed: "authentication.oauth_failed"
        case .authenticationOauthSucceeded: "authentication.oauth_succeeded"
        case .authenticationPasswordFailed: "authentication.password_failed"
        case .authenticationPasswordSucceeded: "authentication.password_succeeded"
        case .authenticationPasskeyFailed: "authentication.passkey_failed"
        case .authenticationPasskeySucceeded: "authentication.passkey_succeeded"
        case .authenticationSsoFailed: "authentication.sso_failed"
        case .authenticationSsoStarted: "authentication.sso_started"
        case .authenticationSsoSucceeded: "authentication.sso_succeeded"
        case .authenticationSsoTimedOut: "authentication.sso_timed_out"
        case .radarChallengeCreated: "radar.challenge_created"
        case .authenticationRadarRiskDetected: "authentication.radar_risk_detected"
        case .authenticationReauthenticationSucceeded: "authentication.reauthentication_succeeded"
        case .authenticationFactorCreated: "authentication_factor.created"
        case .authenticationFactorDeleted: "authentication_factor.deleted"
        case .authenticationFactorVerified: "authentication_factor.verified"
        case .apiKeyCreated: "api_key.created"
        case .apiKeyRevoked: "api_key.revoked"
        case .apiKeyUpdated: "api_key.updated"
        case .applicationTokenExchangeFailed: "application.token_exchange_failed"
        case .applicationTokenExchangeSucceeded: "application.token_exchange_succeeded"
        case .connectionActivated: "connection.activated"
        case .connectionDeactivated: "connection.deactivated"
        case .connectionSamlCertificateRenewalRequired: "connection.saml_certificate_renewal_required"
        case .connectionSamlCertificateRenewed: "connection.saml_certificate_renewed"
        case .connectionSamlCertificateReplaced: "connection.saml_certificate_replaced"
        case .connectionSamlCertificateRetired: "connection.saml_certificate_retired"
        case .connectionDeleted: "connection.deleted"
        case .dsyncActivated: "dsync.activated"
        case .dsyncDeleted: "dsync.deleted"
        case .dsyncGroupCreated: "dsync.group.created"
        case .dsyncGroupDeleted: "dsync.group.deleted"
        case .dsyncGroupUpdated: "dsync.group.updated"
        case .dsyncGroupUserAdded: "dsync.group.user_added"
        case .dsyncGroupUserRemoved: "dsync.group.user_removed"
        case .dsyncUserCreated: "dsync.user.created"
        case .dsyncUserDeleted: "dsync.user.deleted"
        case .dsyncUserUpdated: "dsync.user.updated"
        case .emailVerificationCreated: "email_verification.created"
        case .groupCreated: "group.created"
        case .groupDeleted: "group.deleted"
        case .groupMemberAdded: "group.member_added"
        case .groupMemberRemoved: "group.member_removed"
        case .groupUpdated: "group.updated"
        case .flagCreated: "flag.created"
        case .flagDeleted: "flag.deleted"
        case .flagUpdated: "flag.updated"
        case .flagRuleUpdated: "flag.rule_updated"
        case .featureFlagsFlagCreated: "feature_flags.flag.created"
        case .featureFlagsFlagUpdated: "feature_flags.flag.updated"
        case .featureFlagsFlagDeleted: "feature_flags.flag.deleted"
        case .featureFlagsFlagRuleCreated: "feature_flags.flag_rule.created"
        case .featureFlagsFlagRuleUpdated: "feature_flags.flag_rule.updated"
        case .featureFlagsFlagTargetCreated: "feature_flags.flag_target.created"
        case .featureFlagsFlagRuleDeleted: "feature_flags.flag_rule.deleted"
        case .featureFlagsFlagTargetDeleted: "feature_flags.flag_target.deleted"
        case .invitationAccepted: "invitation.accepted"
        case .invitationCreated: "invitation.created"
        case .invitationResent: "invitation.resent"
        case .invitationRevoked: "invitation.revoked"
        case .issuerTrustCreated: "issuer_trust.created"
        case .issuerTrustDeleted: "issuer_trust.deleted"
        case .issuerTrustUpdated: "issuer_trust.updated"
        case .magicAuthCreated: "magic_auth.created"
        case .organizationCreated: "organization.created"
        case .organizationDeleted: "organization.deleted"
        case .organizationUpdated: "organization.updated"
        case .organizationDomainCreated: "organization_domain.created"
        case .organizationDomainDeleted: "organization_domain.deleted"
        case .organizationDomainUpdated: "organization_domain.updated"
        case .organizationDomainVerified: "organization_domain.verified"
        case .organizationDomainVerificationFailed: "organization_domain.verification_failed"
        case .passwordResetCreated: "password_reset.created"
        case .passwordResetSucceeded: "password_reset.succeeded"
        case .userCreated: "user.created"
        case .userUpdated: "user.updated"
        case .userDeleted: "user.deleted"
        case .organizationMembershipCreated: "organization_membership.created"
        case .organizationMembershipDeleted: "organization_membership.deleted"
        case .organizationMembershipUpdated: "organization_membership.updated"
        case .roleCreated: "role.created"
        case .roleDeleted: "role.deleted"
        case .roleUpdated: "role.updated"
        case .organizationRoleCreated: "organization_role.created"
        case .organizationRoleDeleted: "organization_role.deleted"
        case .organizationRoleUpdated: "organization_role.updated"
        case .permissionCreated: "permission.created"
        case .permissionDeleted: "permission.deleted"
        case .permissionUpdated: "permission.updated"
        case .pipesAccountConnectionAddFailed: "pipes.account_connection.add_failed"
        case .pipesAccountConnectionConnected: "pipes.account_connection.connected"
        case .pipesAccountConnectionConnectionFailed: "pipes.account_connection.connection_failed"
        case .pipesAccountConnectionDisconnected: "pipes.account_connection.disconnected"
        case .pipesAccountConnectionReauthorizationNeeded: "pipes.account_connection.reauthorization_needed"
        case .pipesConnectedAccountConnected: "pipes.connected_account.connected"
        case .pipesConnectedAccountConnectionFailed: "pipes.connected_account.connection_failed"
        case .pipesConnectedAccountDisconnected: "pipes.connected_account.disconnected"
        case .pipesConnectedAccountReauthorizationNeeded: "pipes.connected_account.reauthorization_needed"
        case .protectedResourceCreated: "protected_resource.created"
        case .protectedResourceDeleted: "protected_resource.deleted"
        case .protectedResourceUpdated: "protected_resource.updated"
        case .sessionCreated: "session.created"
        case .sessionRevoked: "session.revoked"
        case .waitlistUserApproved: "waitlist_user.approved"
        case .waitlistUserCreated: "waitlist_user.created"
        case .waitlistUserDenied: "waitlist_user.denied"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts3.WebhookEndpoints.Request.Create {
    public enum Events: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case agentBlueprintCreated
        case agentBlueprintDeleted
        case agentBlueprintUpdated
        case agentIdentityDeleted
        case agentIdentityMerged
        case agentInstanceCreated
        case agentInstanceDeleted
        case agentInstanceSessionCreated
        case agentInstanceSessionRevoked
        case agentRegistrationCreated
        case agentRegistrationClaimAttemptCreated
        case agentRegistrationClaimCompleted
        case agentRegistrationCredentialIssued
        case agentRegistrationDeleted
        case agentRegistrationRefreshed
        case agentRegistrationExpired
        case agentRegistrationOrganizationSwitched
        case agentRegistrationRevoked
        case authenticationEmailVerificationSucceeded
        case authenticationMagicAuthFailed
        case authenticationMagicAuthSucceeded
        case authenticationMfaSucceeded
        case authenticationOauthFailed
        case authenticationOauthSucceeded
        case authenticationPasswordFailed
        case authenticationPasswordSucceeded
        case authenticationPasskeyFailed
        case authenticationPasskeySucceeded
        case authenticationSsoFailed
        case authenticationSsoStarted
        case authenticationSsoSucceeded
        case authenticationSsoTimedOut
        case radarChallengeCreated
        case authenticationRadarRiskDetected
        case authenticationReauthenticationSucceeded
        case authenticationFactorCreated
        case authenticationFactorDeleted
        case authenticationFactorVerified
        case apiKeyCreated
        case apiKeyRevoked
        case apiKeyUpdated
        case applicationTokenExchangeFailed
        case applicationTokenExchangeSucceeded
        case connectionActivated
        case connectionDeactivated
        case connectionSamlCertificateRenewalRequired
        case connectionSamlCertificateRenewed
        case connectionSamlCertificateReplaced
        case connectionSamlCertificateRetired
        case connectionDeleted
        case dsyncActivated
        case dsyncDeleted
        case dsyncGroupCreated
        case dsyncGroupDeleted
        case dsyncGroupUpdated
        case dsyncGroupUserAdded
        case dsyncGroupUserRemoved
        case dsyncUserCreated
        case dsyncUserDeleted
        case dsyncUserUpdated
        case emailVerificationCreated
        case groupCreated
        case groupDeleted
        case groupMemberAdded
        case groupMemberRemoved
        case groupUpdated
        case flagCreated
        case flagDeleted
        case flagUpdated
        case flagRuleUpdated
        case featureFlagsFlagCreated
        case featureFlagsFlagUpdated
        case featureFlagsFlagDeleted
        case featureFlagsFlagRuleCreated
        case featureFlagsFlagRuleUpdated
        case featureFlagsFlagTargetCreated
        case featureFlagsFlagRuleDeleted
        case featureFlagsFlagTargetDeleted
        case invitationAccepted
        case invitationCreated
        case invitationResent
        case invitationRevoked
        case issuerTrustCreated
        case issuerTrustDeleted
        case issuerTrustUpdated
        case magicAuthCreated
        case organizationCreated
        case organizationDeleted
        case organizationUpdated
        case organizationDomainCreated
        case organizationDomainDeleted
        case organizationDomainUpdated
        case organizationDomainVerified
        case organizationDomainVerificationFailed
        case passwordResetCreated
        case passwordResetSucceeded
        case userCreated
        case userUpdated
        case userDeleted
        case organizationMembershipCreated
        case organizationMembershipDeleted
        case organizationMembershipUpdated
        case roleCreated
        case roleDeleted
        case roleUpdated
        case organizationRoleCreated
        case organizationRoleDeleted
        case organizationRoleUpdated
        case permissionCreated
        case permissionDeleted
        case permissionUpdated
        case pipesAccountConnectionAddFailed
        case pipesAccountConnectionConnected
        case pipesAccountConnectionConnectionFailed
        case pipesAccountConnectionDisconnected
        case pipesAccountConnectionReauthorizationNeeded
        case pipesConnectedAccountConnected
        case pipesConnectedAccountConnectionFailed
        case pipesConnectedAccountDisconnected
        case pipesConnectedAccountReauthorizationNeeded
        case protectedResourceCreated
        case protectedResourceDeleted
        case protectedResourceUpdated
        case sessionCreated
        case sessionRevoked
        case waitlistUserApproved
        case waitlistUserCreated
        case waitlistUserDenied
        case other(String)
    }
}

extension WorkOSContracts3.WebhookEndpoints.Request.Update.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "enabled": .enabled
            case "disabled": .disabled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .enabled: "enabled"
        case .disabled: "disabled"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts3.WebhookEndpoints.Request.Update.Events {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "agent.blueprint.created": .agentBlueprintCreated
            case "agent.blueprint.deleted": .agentBlueprintDeleted
            case "agent.blueprint.updated": .agentBlueprintUpdated
            case "agent.identity.deleted": .agentIdentityDeleted
            case "agent.identity.merged": .agentIdentityMerged
            case "agent.instance.created": .agentInstanceCreated
            case "agent.instance.deleted": .agentInstanceDeleted
            case "agent.instance.session.created": .agentInstanceSessionCreated
            case "agent.instance.session.revoked": .agentInstanceSessionRevoked
            case "agent.registration.created": .agentRegistrationCreated
            case "agent.registration.claim.attempt.created": .agentRegistrationClaimAttemptCreated
            case "agent.registration.claim.completed": .agentRegistrationClaimCompleted
            case "agent.registration.credential.issued": .agentRegistrationCredentialIssued
            case "agent.registration.deleted": .agentRegistrationDeleted
            case "agent.registration.refreshed": .agentRegistrationRefreshed
            case "agent.registration.expired": .agentRegistrationExpired
            case "agent.registration.organization.switched": .agentRegistrationOrganizationSwitched
            case "agent.registration.revoked": .agentRegistrationRevoked
            case "authentication.email_verification_succeeded": .authenticationEmailVerificationSucceeded
            case "authentication.magic_auth_failed": .authenticationMagicAuthFailed
            case "authentication.magic_auth_succeeded": .authenticationMagicAuthSucceeded
            case "authentication.mfa_succeeded": .authenticationMfaSucceeded
            case "authentication.oauth_failed": .authenticationOauthFailed
            case "authentication.oauth_succeeded": .authenticationOauthSucceeded
            case "authentication.password_failed": .authenticationPasswordFailed
            case "authentication.password_succeeded": .authenticationPasswordSucceeded
            case "authentication.passkey_failed": .authenticationPasskeyFailed
            case "authentication.passkey_succeeded": .authenticationPasskeySucceeded
            case "authentication.sso_failed": .authenticationSsoFailed
            case "authentication.sso_started": .authenticationSsoStarted
            case "authentication.sso_succeeded": .authenticationSsoSucceeded
            case "authentication.sso_timed_out": .authenticationSsoTimedOut
            case "radar.challenge_created": .radarChallengeCreated
            case "authentication.radar_risk_detected": .authenticationRadarRiskDetected
            case "authentication.reauthentication_succeeded": .authenticationReauthenticationSucceeded
            case "authentication_factor.created": .authenticationFactorCreated
            case "authentication_factor.deleted": .authenticationFactorDeleted
            case "authentication_factor.verified": .authenticationFactorVerified
            case "api_key.created": .apiKeyCreated
            case "api_key.revoked": .apiKeyRevoked
            case "api_key.updated": .apiKeyUpdated
            case "application.token_exchange_failed": .applicationTokenExchangeFailed
            case "application.token_exchange_succeeded": .applicationTokenExchangeSucceeded
            case "connection.activated": .connectionActivated
            case "connection.deactivated": .connectionDeactivated
            case "connection.saml_certificate_renewal_required": .connectionSamlCertificateRenewalRequired
            case "connection.saml_certificate_renewed": .connectionSamlCertificateRenewed
            case "connection.saml_certificate_replaced": .connectionSamlCertificateReplaced
            case "connection.saml_certificate_retired": .connectionSamlCertificateRetired
            case "connection.deleted": .connectionDeleted
            case "dsync.activated": .dsyncActivated
            case "dsync.deleted": .dsyncDeleted
            case "dsync.group.created": .dsyncGroupCreated
            case "dsync.group.deleted": .dsyncGroupDeleted
            case "dsync.group.updated": .dsyncGroupUpdated
            case "dsync.group.user_added": .dsyncGroupUserAdded
            case "dsync.group.user_removed": .dsyncGroupUserRemoved
            case "dsync.user.created": .dsyncUserCreated
            case "dsync.user.deleted": .dsyncUserDeleted
            case "dsync.user.updated": .dsyncUserUpdated
            case "email_verification.created": .emailVerificationCreated
            case "group.created": .groupCreated
            case "group.deleted": .groupDeleted
            case "group.member_added": .groupMemberAdded
            case "group.member_removed": .groupMemberRemoved
            case "group.updated": .groupUpdated
            case "flag.created": .flagCreated
            case "flag.deleted": .flagDeleted
            case "flag.updated": .flagUpdated
            case "flag.rule_updated": .flagRuleUpdated
            case "feature_flags.flag.created": .featureFlagsFlagCreated
            case "feature_flags.flag.updated": .featureFlagsFlagUpdated
            case "feature_flags.flag.deleted": .featureFlagsFlagDeleted
            case "feature_flags.flag_rule.created": .featureFlagsFlagRuleCreated
            case "feature_flags.flag_rule.updated": .featureFlagsFlagRuleUpdated
            case "feature_flags.flag_target.created": .featureFlagsFlagTargetCreated
            case "feature_flags.flag_rule.deleted": .featureFlagsFlagRuleDeleted
            case "feature_flags.flag_target.deleted": .featureFlagsFlagTargetDeleted
            case "invitation.accepted": .invitationAccepted
            case "invitation.created": .invitationCreated
            case "invitation.resent": .invitationResent
            case "invitation.revoked": .invitationRevoked
            case "issuer_trust.created": .issuerTrustCreated
            case "issuer_trust.deleted": .issuerTrustDeleted
            case "issuer_trust.updated": .issuerTrustUpdated
            case "magic_auth.created": .magicAuthCreated
            case "organization.created": .organizationCreated
            case "organization.deleted": .organizationDeleted
            case "organization.updated": .organizationUpdated
            case "organization_domain.created": .organizationDomainCreated
            case "organization_domain.deleted": .organizationDomainDeleted
            case "organization_domain.updated": .organizationDomainUpdated
            case "organization_domain.verified": .organizationDomainVerified
            case "organization_domain.verification_failed": .organizationDomainVerificationFailed
            case "password_reset.created": .passwordResetCreated
            case "password_reset.succeeded": .passwordResetSucceeded
            case "user.created": .userCreated
            case "user.updated": .userUpdated
            case "user.deleted": .userDeleted
            case "organization_membership.created": .organizationMembershipCreated
            case "organization_membership.deleted": .organizationMembershipDeleted
            case "organization_membership.updated": .organizationMembershipUpdated
            case "role.created": .roleCreated
            case "role.deleted": .roleDeleted
            case "role.updated": .roleUpdated
            case "organization_role.created": .organizationRoleCreated
            case "organization_role.deleted": .organizationRoleDeleted
            case "organization_role.updated": .organizationRoleUpdated
            case "permission.created": .permissionCreated
            case "permission.deleted": .permissionDeleted
            case "permission.updated": .permissionUpdated
            case "pipes.account_connection.add_failed": .pipesAccountConnectionAddFailed
            case "pipes.account_connection.connected": .pipesAccountConnectionConnected
            case "pipes.account_connection.connection_failed": .pipesAccountConnectionConnectionFailed
            case "pipes.account_connection.disconnected": .pipesAccountConnectionDisconnected
            case "pipes.account_connection.reauthorization_needed": .pipesAccountConnectionReauthorizationNeeded
            case "pipes.connected_account.connected": .pipesConnectedAccountConnected
            case "pipes.connected_account.connection_failed": .pipesConnectedAccountConnectionFailed
            case "pipes.connected_account.disconnected": .pipesConnectedAccountDisconnected
            case "pipes.connected_account.reauthorization_needed": .pipesConnectedAccountReauthorizationNeeded
            case "protected_resource.created": .protectedResourceCreated
            case "protected_resource.deleted": .protectedResourceDeleted
            case "protected_resource.updated": .protectedResourceUpdated
            case "session.created": .sessionCreated
            case "session.revoked": .sessionRevoked
            case "waitlist_user.approved": .waitlistUserApproved
            case "waitlist_user.created": .waitlistUserCreated
            case "waitlist_user.denied": .waitlistUserDenied
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .agentBlueprintCreated: "agent.blueprint.created"
        case .agentBlueprintDeleted: "agent.blueprint.deleted"
        case .agentBlueprintUpdated: "agent.blueprint.updated"
        case .agentIdentityDeleted: "agent.identity.deleted"
        case .agentIdentityMerged: "agent.identity.merged"
        case .agentInstanceCreated: "agent.instance.created"
        case .agentInstanceDeleted: "agent.instance.deleted"
        case .agentInstanceSessionCreated: "agent.instance.session.created"
        case .agentInstanceSessionRevoked: "agent.instance.session.revoked"
        case .agentRegistrationCreated: "agent.registration.created"
        case .agentRegistrationClaimAttemptCreated: "agent.registration.claim.attempt.created"
        case .agentRegistrationClaimCompleted: "agent.registration.claim.completed"
        case .agentRegistrationCredentialIssued: "agent.registration.credential.issued"
        case .agentRegistrationDeleted: "agent.registration.deleted"
        case .agentRegistrationRefreshed: "agent.registration.refreshed"
        case .agentRegistrationExpired: "agent.registration.expired"
        case .agentRegistrationOrganizationSwitched: "agent.registration.organization.switched"
        case .agentRegistrationRevoked: "agent.registration.revoked"
        case .authenticationEmailVerificationSucceeded: "authentication.email_verification_succeeded"
        case .authenticationMagicAuthFailed: "authentication.magic_auth_failed"
        case .authenticationMagicAuthSucceeded: "authentication.magic_auth_succeeded"
        case .authenticationMfaSucceeded: "authentication.mfa_succeeded"
        case .authenticationOauthFailed: "authentication.oauth_failed"
        case .authenticationOauthSucceeded: "authentication.oauth_succeeded"
        case .authenticationPasswordFailed: "authentication.password_failed"
        case .authenticationPasswordSucceeded: "authentication.password_succeeded"
        case .authenticationPasskeyFailed: "authentication.passkey_failed"
        case .authenticationPasskeySucceeded: "authentication.passkey_succeeded"
        case .authenticationSsoFailed: "authentication.sso_failed"
        case .authenticationSsoStarted: "authentication.sso_started"
        case .authenticationSsoSucceeded: "authentication.sso_succeeded"
        case .authenticationSsoTimedOut: "authentication.sso_timed_out"
        case .radarChallengeCreated: "radar.challenge_created"
        case .authenticationRadarRiskDetected: "authentication.radar_risk_detected"
        case .authenticationReauthenticationSucceeded: "authentication.reauthentication_succeeded"
        case .authenticationFactorCreated: "authentication_factor.created"
        case .authenticationFactorDeleted: "authentication_factor.deleted"
        case .authenticationFactorVerified: "authentication_factor.verified"
        case .apiKeyCreated: "api_key.created"
        case .apiKeyRevoked: "api_key.revoked"
        case .apiKeyUpdated: "api_key.updated"
        case .applicationTokenExchangeFailed: "application.token_exchange_failed"
        case .applicationTokenExchangeSucceeded: "application.token_exchange_succeeded"
        case .connectionActivated: "connection.activated"
        case .connectionDeactivated: "connection.deactivated"
        case .connectionSamlCertificateRenewalRequired: "connection.saml_certificate_renewal_required"
        case .connectionSamlCertificateRenewed: "connection.saml_certificate_renewed"
        case .connectionSamlCertificateReplaced: "connection.saml_certificate_replaced"
        case .connectionSamlCertificateRetired: "connection.saml_certificate_retired"
        case .connectionDeleted: "connection.deleted"
        case .dsyncActivated: "dsync.activated"
        case .dsyncDeleted: "dsync.deleted"
        case .dsyncGroupCreated: "dsync.group.created"
        case .dsyncGroupDeleted: "dsync.group.deleted"
        case .dsyncGroupUpdated: "dsync.group.updated"
        case .dsyncGroupUserAdded: "dsync.group.user_added"
        case .dsyncGroupUserRemoved: "dsync.group.user_removed"
        case .dsyncUserCreated: "dsync.user.created"
        case .dsyncUserDeleted: "dsync.user.deleted"
        case .dsyncUserUpdated: "dsync.user.updated"
        case .emailVerificationCreated: "email_verification.created"
        case .groupCreated: "group.created"
        case .groupDeleted: "group.deleted"
        case .groupMemberAdded: "group.member_added"
        case .groupMemberRemoved: "group.member_removed"
        case .groupUpdated: "group.updated"
        case .flagCreated: "flag.created"
        case .flagDeleted: "flag.deleted"
        case .flagUpdated: "flag.updated"
        case .flagRuleUpdated: "flag.rule_updated"
        case .featureFlagsFlagCreated: "feature_flags.flag.created"
        case .featureFlagsFlagUpdated: "feature_flags.flag.updated"
        case .featureFlagsFlagDeleted: "feature_flags.flag.deleted"
        case .featureFlagsFlagRuleCreated: "feature_flags.flag_rule.created"
        case .featureFlagsFlagRuleUpdated: "feature_flags.flag_rule.updated"
        case .featureFlagsFlagTargetCreated: "feature_flags.flag_target.created"
        case .featureFlagsFlagRuleDeleted: "feature_flags.flag_rule.deleted"
        case .featureFlagsFlagTargetDeleted: "feature_flags.flag_target.deleted"
        case .invitationAccepted: "invitation.accepted"
        case .invitationCreated: "invitation.created"
        case .invitationResent: "invitation.resent"
        case .invitationRevoked: "invitation.revoked"
        case .issuerTrustCreated: "issuer_trust.created"
        case .issuerTrustDeleted: "issuer_trust.deleted"
        case .issuerTrustUpdated: "issuer_trust.updated"
        case .magicAuthCreated: "magic_auth.created"
        case .organizationCreated: "organization.created"
        case .organizationDeleted: "organization.deleted"
        case .organizationUpdated: "organization.updated"
        case .organizationDomainCreated: "organization_domain.created"
        case .organizationDomainDeleted: "organization_domain.deleted"
        case .organizationDomainUpdated: "organization_domain.updated"
        case .organizationDomainVerified: "organization_domain.verified"
        case .organizationDomainVerificationFailed: "organization_domain.verification_failed"
        case .passwordResetCreated: "password_reset.created"
        case .passwordResetSucceeded: "password_reset.succeeded"
        case .userCreated: "user.created"
        case .userUpdated: "user.updated"
        case .userDeleted: "user.deleted"
        case .organizationMembershipCreated: "organization_membership.created"
        case .organizationMembershipDeleted: "organization_membership.deleted"
        case .organizationMembershipUpdated: "organization_membership.updated"
        case .roleCreated: "role.created"
        case .roleDeleted: "role.deleted"
        case .roleUpdated: "role.updated"
        case .organizationRoleCreated: "organization_role.created"
        case .organizationRoleDeleted: "organization_role.deleted"
        case .organizationRoleUpdated: "organization_role.updated"
        case .permissionCreated: "permission.created"
        case .permissionDeleted: "permission.deleted"
        case .permissionUpdated: "permission.updated"
        case .pipesAccountConnectionAddFailed: "pipes.account_connection.add_failed"
        case .pipesAccountConnectionConnected: "pipes.account_connection.connected"
        case .pipesAccountConnectionConnectionFailed: "pipes.account_connection.connection_failed"
        case .pipesAccountConnectionDisconnected: "pipes.account_connection.disconnected"
        case .pipesAccountConnectionReauthorizationNeeded: "pipes.account_connection.reauthorization_needed"
        case .pipesConnectedAccountConnected: "pipes.connected_account.connected"
        case .pipesConnectedAccountConnectionFailed: "pipes.connected_account.connection_failed"
        case .pipesConnectedAccountDisconnected: "pipes.connected_account.disconnected"
        case .pipesConnectedAccountReauthorizationNeeded: "pipes.connected_account.reauthorization_needed"
        case .protectedResourceCreated: "protected_resource.created"
        case .protectedResourceDeleted: "protected_resource.deleted"
        case .protectedResourceUpdated: "protected_resource.updated"
        case .sessionCreated: "session.created"
        case .sessionRevoked: "session.revoked"
        case .waitlistUserApproved: "waitlist_user.approved"
        case .waitlistUserCreated: "waitlist_user.created"
        case .waitlistUserDenied: "waitlist_user.denied"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts3.WebhookEndpoints.Request.Update {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case enabled
        case disabled
        case other(String)
    }
}

extension WorkOSContracts3.WebhookEndpoints.Request.Update {
    public enum Events: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case agentBlueprintCreated
        case agentBlueprintDeleted
        case agentBlueprintUpdated
        case agentIdentityDeleted
        case agentIdentityMerged
        case agentInstanceCreated
        case agentInstanceDeleted
        case agentInstanceSessionCreated
        case agentInstanceSessionRevoked
        case agentRegistrationCreated
        case agentRegistrationClaimAttemptCreated
        case agentRegistrationClaimCompleted
        case agentRegistrationCredentialIssued
        case agentRegistrationDeleted
        case agentRegistrationRefreshed
        case agentRegistrationExpired
        case agentRegistrationOrganizationSwitched
        case agentRegistrationRevoked
        case authenticationEmailVerificationSucceeded
        case authenticationMagicAuthFailed
        case authenticationMagicAuthSucceeded
        case authenticationMfaSucceeded
        case authenticationOauthFailed
        case authenticationOauthSucceeded
        case authenticationPasswordFailed
        case authenticationPasswordSucceeded
        case authenticationPasskeyFailed
        case authenticationPasskeySucceeded
        case authenticationSsoFailed
        case authenticationSsoStarted
        case authenticationSsoSucceeded
        case authenticationSsoTimedOut
        case radarChallengeCreated
        case authenticationRadarRiskDetected
        case authenticationReauthenticationSucceeded
        case authenticationFactorCreated
        case authenticationFactorDeleted
        case authenticationFactorVerified
        case apiKeyCreated
        case apiKeyRevoked
        case apiKeyUpdated
        case applicationTokenExchangeFailed
        case applicationTokenExchangeSucceeded
        case connectionActivated
        case connectionDeactivated
        case connectionSamlCertificateRenewalRequired
        case connectionSamlCertificateRenewed
        case connectionSamlCertificateReplaced
        case connectionSamlCertificateRetired
        case connectionDeleted
        case dsyncActivated
        case dsyncDeleted
        case dsyncGroupCreated
        case dsyncGroupDeleted
        case dsyncGroupUpdated
        case dsyncGroupUserAdded
        case dsyncGroupUserRemoved
        case dsyncUserCreated
        case dsyncUserDeleted
        case dsyncUserUpdated
        case emailVerificationCreated
        case groupCreated
        case groupDeleted
        case groupMemberAdded
        case groupMemberRemoved
        case groupUpdated
        case flagCreated
        case flagDeleted
        case flagUpdated
        case flagRuleUpdated
        case featureFlagsFlagCreated
        case featureFlagsFlagUpdated
        case featureFlagsFlagDeleted
        case featureFlagsFlagRuleCreated
        case featureFlagsFlagRuleUpdated
        case featureFlagsFlagTargetCreated
        case featureFlagsFlagRuleDeleted
        case featureFlagsFlagTargetDeleted
        case invitationAccepted
        case invitationCreated
        case invitationResent
        case invitationRevoked
        case issuerTrustCreated
        case issuerTrustDeleted
        case issuerTrustUpdated
        case magicAuthCreated
        case organizationCreated
        case organizationDeleted
        case organizationUpdated
        case organizationDomainCreated
        case organizationDomainDeleted
        case organizationDomainUpdated
        case organizationDomainVerified
        case organizationDomainVerificationFailed
        case passwordResetCreated
        case passwordResetSucceeded
        case userCreated
        case userUpdated
        case userDeleted
        case organizationMembershipCreated
        case organizationMembershipDeleted
        case organizationMembershipUpdated
        case roleCreated
        case roleDeleted
        case roleUpdated
        case organizationRoleCreated
        case organizationRoleDeleted
        case organizationRoleUpdated
        case permissionCreated
        case permissionDeleted
        case permissionUpdated
        case pipesAccountConnectionAddFailed
        case pipesAccountConnectionConnected
        case pipesAccountConnectionConnectionFailed
        case pipesAccountConnectionDisconnected
        case pipesAccountConnectionReauthorizationNeeded
        case pipesConnectedAccountConnected
        case pipesConnectedAccountConnectionFailed
        case pipesConnectedAccountDisconnected
        case pipesConnectedAccountReauthorizationNeeded
        case protectedResourceCreated
        case protectedResourceDeleted
        case protectedResourceUpdated
        case sessionCreated
        case sessionRevoked
        case waitlistUserApproved
        case waitlistUserCreated
        case waitlistUserDenied
        case other(String)
    }
}
