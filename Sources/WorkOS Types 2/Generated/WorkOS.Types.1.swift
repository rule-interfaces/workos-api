public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import WorkOS_Types_1

extension WorkOS {
    public enum Event: Hashable, Sendable, JSON.Coded {
        indirect case actionAuthenticationDenied(WorkOS.Event.ActionAuthenticationDenied)
        indirect case actionUserRegistrationDenied(WorkOS.Event.ActionUserRegistrationDenied)
        indirect case agentBlueprintCreated(WorkOS.Event.AgentBlueprintCreated)
        indirect case agentBlueprintDeleted(WorkOS.Event.AgentBlueprintDeleted)
        indirect case agentBlueprintUpdated(WorkOS.Event.AgentBlueprintUpdated)
        indirect case agentIdentityDeleted(WorkOS.Event.AgentIdentityDeleted)
        indirect case agentIdentityMerged(WorkOS.Event.AgentIdentityMerged)
        indirect case agentInstanceCreated(WorkOS.Event.AgentInstanceCreated)
        indirect case agentInstanceDeleted(WorkOS.Event.AgentInstanceDeleted)
        indirect case agentInstanceSessionCreated(WorkOS.Event.AgentInstanceSessionCreated)
        indirect case agentInstanceSessionRevoked(WorkOS.Event.AgentInstanceSessionRevoked)
        indirect case agentRegistrationClaimAttemptCreated(WorkOS.Event.AgentRegistrationClaimAttemptCreated)
        indirect case agentRegistrationClaimCompleted(WorkOS.Event.AgentRegistrationClaimCompleted)
        indirect case agentRegistrationCreated(WorkOS.Event.AgentRegistrationCreated)
        indirect case agentRegistrationCredentialIssued(WorkOS.Event.AgentRegistrationCredentialIssued)
        indirect case agentRegistrationDeleted(WorkOS.Event.AgentRegistrationDeleted)
        indirect case agentRegistrationExpired(WorkOS.Event.AgentRegistrationExpired)
        indirect case agentRegistrationOrganizationSwitched(WorkOS.Event.AgentRegistrationOrganizationSwitched)
        indirect case agentRegistrationRefreshed(WorkOS.Event.AgentRegistrationRefreshed)
        indirect case agentRegistrationRevoked(WorkOS.Event.AgentRegistrationRevoked)
        indirect case apiKeyCreated(WorkOS.Event.ApiKeyCreated)
        indirect case apiKeyRevoked(WorkOS.Event.ApiKeyRevoked)
        indirect case apiKeyUpdated(WorkOS.Event.ApiKeyUpdated)
        indirect case applicationClientAccessDenied(WorkOS.Event.ApplicationClientAccessDenied)
        indirect case applicationGrantCreated(WorkOS.Event.ApplicationGrantCreated)
        indirect case applicationGrantDownscoped(WorkOS.Event.ApplicationGrantDownscoped)
        indirect case applicationGrantRevoked(WorkOS.Event.ApplicationGrantRevoked)
        indirect case applicationTokenExchangeFailed(WorkOS.Event.ApplicationTokenExchangeFailed)
        indirect case applicationTokenExchangeSucceeded(WorkOS.Event.ApplicationTokenExchangeSucceeded)
        indirect case authenticationEmailVerificationFailed(WorkOS.Event.AuthenticationEmailVerificationFailed)
        indirect case authenticationEmailVerificationSucceeded(WorkOS.Event.AuthenticationEmailVerificationSucceeded)
        indirect case authenticationFactorCreated(WorkOS.Event.AuthenticationFactorCreated)
        indirect case authenticationFactorDeleted(WorkOS.Event.AuthenticationFactorDeleted)
        indirect case authenticationFactorVerified(WorkOS.Event.AuthenticationFactorVerified)
        indirect case authenticationMagicAuthFailed(WorkOS.Event.AuthenticationMagicAuthFailed)
        indirect case authenticationMagicAuthSucceeded(WorkOS.Event.AuthenticationMagicAuthSucceeded)
        indirect case authenticationMfaFailed(WorkOS.Event.AuthenticationMfaFailed)
        indirect case authenticationMfaSucceeded(WorkOS.Event.AuthenticationMfaSucceeded)
        indirect case authenticationOauthFailed(WorkOS.Event.AuthenticationOauthFailed)
        indirect case authenticationOauthSucceeded(WorkOS.Event.AuthenticationOauthSucceeded)
        indirect case authenticationPasskeyFailed(WorkOS.Event.AuthenticationPasskeyFailed)
        indirect case authenticationPasskeySucceeded(WorkOS.Event.AuthenticationPasskeySucceeded)
        indirect case authenticationPasswordFailed(WorkOS.Event.AuthenticationPasswordFailed)
        indirect case authenticationPasswordSucceeded(WorkOS.Event.AuthenticationPasswordSucceeded)
        indirect case authenticationRadarRiskDetected(WorkOS.Event.AuthenticationRadarRiskDetected)
        indirect case authenticationReauthenticationSucceeded(WorkOS.Event.AuthenticationReauthenticationSucceeded)
        indirect case authenticationSsoFailed(WorkOS.Event.AuthenticationSsoFailed)
        indirect case authenticationSsoStarted(WorkOS.Event.AuthenticationSsoStarted)
        indirect case authenticationSsoSucceeded(WorkOS.Event.AuthenticationSsoSucceeded)
        indirect case authenticationSsoTimedOut(WorkOS.Event.AuthenticationSsoTimedOut)
        indirect case connectionActivated(WorkOS.Event.ConnectionActivated)
        indirect case connectionDeactivated(WorkOS.Event.ConnectionDeactivated)
        indirect case connectionDeleted(WorkOS.Event.ConnectionDeleted)
        indirect case connectionSamlCertificateRenewalRequired(WorkOS.Event.ConnectionSamlCertificateRenewalRequired)
        indirect case connectionSamlCertificateRenewed(WorkOS.Event.ConnectionSamlCertificateRenewed)
        indirect case connectionSamlCertificateReplaced(WorkOS.Event.ConnectionSamlCertificateReplaced)
        indirect case connectionSamlCertificateRetired(WorkOS.Event.ConnectionSamlCertificateRetired)
        indirect case dsyncActivated(WorkOS.Event.DsyncActivated)
        indirect case dsyncDeleted(WorkOS.Event.DsyncDeleted)
        indirect case dsyncGroupCreated(WorkOS.Event.DsyncGroupCreated)
        indirect case dsyncGroupDeleted(WorkOS.Event.DsyncGroupDeleted)
        indirect case dsyncGroupUpdated(WorkOS.Event.DsyncGroupUpdated)
        indirect case dsyncTokenCreated(WorkOS.Event.DsyncTokenCreated)
        indirect case dsyncTokenRevoked(WorkOS.Event.DsyncTokenRevoked)
        indirect case dsyncGroupUserAdded(WorkOS.Event.DsyncGroupUserAdded)
        indirect case dsyncUserCreated(WorkOS.Event.DsyncUserCreated)
        indirect case dsyncUserDeleted(WorkOS.Event.DsyncUserDeleted)
        indirect case dsyncGroupUserRemoved(WorkOS.Event.DsyncGroupUserRemoved)
        indirect case dsyncUserUpdated(WorkOS.Event.DsyncUserUpdated)
        indirect case emailVerificationCreated(WorkOS.Event.EmailVerificationCreated)
        indirect case featureFlagsFlagCreated(WorkOS.Event.FeatureFlagsFlagCreated)
        indirect case featureFlagsFlagDeleted(WorkOS.Event.FeatureFlagsFlagDeleted)
        indirect case featureFlagsFlagRuleCreated(WorkOS.Event.FeatureFlagsFlagRuleCreated)
        indirect case featureFlagsFlagRuleDeleted(WorkOS.Event.FeatureFlagsFlagRuleDeleted)
        indirect case featureFlagsFlagRuleUpdated(WorkOS.Event.FeatureFlagsFlagRuleUpdated)
        indirect case featureFlagsFlagUpdated(WorkOS.Event.FeatureFlagsFlagUpdated)
        indirect case flagCreated(WorkOS.Event.FlagCreated)
        indirect case flagDeleted(WorkOS.Event.FlagDeleted)
        indirect case flagRuleUpdated(WorkOS.Event.FlagRuleUpdated)
        indirect case featureFlagsFlagTargetCreated(WorkOS.Event.FeatureFlagsFlagTargetCreated)
        indirect case featureFlagsFlagTargetDeleted(WorkOS.Event.FeatureFlagsFlagTargetDeleted)
        indirect case flagUpdated(WorkOS.Event.FlagUpdated)
        indirect case groupCreated(WorkOS.Event.GroupCreated)
        indirect case groupDeleted(WorkOS.Event.GroupDeleted)
        indirect case groupMemberAdded(WorkOS.Event.GroupMemberAdded)
        indirect case groupMemberRemoved(WorkOS.Event.GroupMemberRemoved)
        indirect case groupUpdated(WorkOS.Event.GroupUpdated)
        indirect case invitationAccepted(WorkOS.Event.InvitationAccepted)
        indirect case invitationCreated(WorkOS.Event.InvitationCreated)
        indirect case invitationResent(WorkOS.Event.InvitationResent)
        indirect case invitationRevoked(WorkOS.Event.InvitationRevoked)
        indirect case issuerTrustCreated(WorkOS.Event.IssuerTrustCreated)
        indirect case issuerTrustDeleted(WorkOS.Event.IssuerTrustDeleted)
        indirect case issuerTrustUpdated(WorkOS.Event.IssuerTrustUpdated)
        indirect case magicAuthCreated(WorkOS.Event.MagicAuthCreated)
        indirect case organizationCreated(WorkOS.Event.OrganizationCreated)
        indirect case organizationDeleted(WorkOS.Event.OrganizationDeleted)
        indirect case organizationDomainCreated(WorkOS.Event.OrganizationDomainCreated)
        indirect case organizationDomainDeleted(WorkOS.Event.OrganizationDomainDeleted)
        indirect case organizationDomainUpdated(WorkOS.Event.OrganizationDomainUpdated)
        indirect case organizationDomainVerificationFailed(WorkOS.Event.OrganizationDomainVerificationFailed)
        indirect case organizationDomainVerified(WorkOS.Event.OrganizationDomainVerified)
        indirect case organizationMembershipCreated(WorkOS.Event.OrganizationMembershipCreated)
        indirect case organizationMembershipDeleted(WorkOS.Event.OrganizationMembershipDeleted)
        indirect case organizationMembershipUpdated(WorkOS.Event.OrganizationMembershipUpdated)
        indirect case organizationRoleCreated(WorkOS.Event.OrganizationRoleCreated)
        indirect case organizationRoleDeleted(WorkOS.Event.OrganizationRoleDeleted)
        indirect case organizationRoleUpdated(WorkOS.Event.OrganizationRoleUpdated)
        indirect case organizationUpdated(WorkOS.Event.OrganizationUpdated)
        indirect case passwordResetCreated(WorkOS.Event.PasswordResetCreated)
        indirect case passwordResetSucceeded(WorkOS.Event.PasswordResetSucceeded)
        indirect case permissionCreated(WorkOS.Event.PermissionCreated)
        indirect case permissionDeleted(WorkOS.Event.PermissionDeleted)
        indirect case permissionUpdated(WorkOS.Event.PermissionUpdated)
        indirect case pipesAccountConnectionAddFailed(WorkOS.Event.PipesAccountConnectionAddFailed)
        indirect case pipesAccountConnectionConnected(WorkOS.Event.PipesAccountConnectionConnected)
        indirect case pipesAccountConnectionConnectionFailed(WorkOS.Event.PipesAccountConnectionConnectionFailed)
        indirect case pipesAccountConnectionDisconnected(WorkOS.Event.PipesAccountConnectionDisconnected)
        indirect case pipesAccountConnectionReauthorizationNeeded(WorkOS.Event.PipesAccountConnectionReauthorizationNeeded)
        indirect case pipesConnectedAccountConnected(WorkOS.Event.PipesConnectedAccountConnected)
        indirect case pipesConnectedAccountConnectionFailed(WorkOS.Event.PipesConnectedAccountConnectionFailed)
        indirect case pipesConnectedAccountDisconnected(WorkOS.Event.PipesConnectedAccountDisconnected)
        indirect case pipesConnectedAccountReauthorizationNeeded(WorkOS.Event.PipesConnectedAccountReauthorizationNeeded)
        indirect case protectedResourceCreated(WorkOS.Event.ProtectedResourceCreated)
        indirect case protectedResourceDeleted(WorkOS.Event.ProtectedResourceDeleted)
        indirect case protectedResourceUpdated(WorkOS.Event.ProtectedResourceUpdated)
        indirect case radarChallengeCreated(WorkOS.Event.RadarChallengeCreated)
        indirect case resourceExportCompleted(WorkOS.Event.ResourceExportCompleted)
        indirect case resourceExportCreated(WorkOS.Event.ResourceExportCreated)
        indirect case resourceExportDownloaded(WorkOS.Event.ResourceExportDownloaded)
        indirect case resourceExportFailed(WorkOS.Event.ResourceExportFailed)
        indirect case roleCreated(WorkOS.Event.RoleCreated)
        indirect case roleDeleted(WorkOS.Event.RoleDeleted)
        indirect case roleUpdated(WorkOS.Event.RoleUpdated)
        indirect case sessionCreated(WorkOS.Event.SessionCreated)
        indirect case sessionRevoked(WorkOS.Event.SessionRevoked)
        indirect case userCreated(WorkOS.Event.UserCreated)
        indirect case userDeleted(WorkOS.Event.UserDeleted)
        indirect case userUpdated(WorkOS.Event.UserUpdated)
        indirect case vaultByokKeyDeleted(WorkOS.Event.VaultByokKeyDeleted)
        indirect case vaultByokKeyVerificationCompleted(WorkOS.Event.VaultByokKeyVerificationCompleted)
        indirect case vaultDataCreated(WorkOS.Event.VaultDataCreated)
        indirect case vaultDataDeleted(WorkOS.Event.VaultDataDeleted)
        indirect case vaultDataRead(WorkOS.Event.VaultDataRead)
        indirect case vaultDataUpdated(WorkOS.Event.VaultDataUpdated)
        indirect case vaultDekDecrypted(WorkOS.Event.VaultDekDecrypted)
        indirect case vaultDekRead(WorkOS.Event.VaultDekRead)
        indirect case vaultDekRekeyed(WorkOS.Event.VaultDekRekeyed)
        indirect case vaultKekCreated(WorkOS.Event.VaultKekCreated)
        indirect case vaultKekDeleted(WorkOS.Event.VaultKekDeleted)
        indirect case vaultMetadataRead(WorkOS.Event.VaultMetadataRead)
        indirect case vaultNamesListed(WorkOS.Event.VaultNamesListed)
        indirect case waitlistUserApproved(WorkOS.Event.WaitlistUserApproved)
        indirect case waitlistUserCreated(WorkOS.Event.WaitlistUserCreated)
        indirect case waitlistUserDenied(WorkOS.Event.WaitlistUserDenied)
        case other(JSON)
    }
}

extension WorkOS.Event.ActionAuthenticationDenied.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ActionAuthenticationDenied.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.ActionAuthenticationDenied.Data.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.Event.ActionAuthenticationDenied.Data.Verdict {
    public var description: String { rawValue }
}

extension WorkOS.Event.ActionAuthenticationDenied.Data {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authentication
    }
}

extension WorkOS.Event.ActionAuthenticationDenied.Data {
    public enum Verdict: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deny = "Deny"
    }
}

extension WorkOS.Event.ActionAuthenticationDenied {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.ActionAuthenticationDenied {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case actionAuthenticationDenied = "action.authentication.denied"
    }
}

extension WorkOS.Event.ActionAuthenticationDenied {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var actionEndpointId: String
        public var actionExecutionId: String
        public let type: WorkOS.Event.ActionAuthenticationDenied.Data.TypeValue
        public let verdict: WorkOS.Event.ActionAuthenticationDenied.Data.Verdict
        public var userId: String
        public var email: String
        public var organizationId: String?
        public var ipAddress: String?
        public var userAgent: String?

        public init(actionEndpointId: String, actionExecutionId: String, userId: String, email: String, organizationId: String? = nil, ipAddress: String? = nil, userAgent: String? = nil) {
            self.actionEndpointId = actionEndpointId
            self.actionExecutionId = actionExecutionId
            self.userId = userId
            self.email = email
            self.organizationId = organizationId
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.type = .authentication
            self.verdict = .deny
        }

        private init(
            actionEndpointId: String,
            actionExecutionId: String,
            type: WorkOS.Event.ActionAuthenticationDenied.Data.TypeValue,
            verdict: WorkOS.Event.ActionAuthenticationDenied.Data.Verdict,
            userId: String,
            email: String,
            organizationId: String?,
            ipAddress: String?,
            userAgent: String?
        ) {
            self.actionEndpointId = actionEndpointId
            self.actionExecutionId = actionExecutionId
            self.type = type
            self.verdict = verdict
            self.userId = userId
            self.email = email
            self.organizationId = organizationId
            self.ipAddress = ipAddress
            self.userAgent = userAgent
        }
    }
}

extension WorkOS.Event.ActionUserRegistrationDenied.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ActionUserRegistrationDenied.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.ActionUserRegistrationDenied.Data.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.Event.ActionUserRegistrationDenied.Data.Verdict {
    public var description: String { rawValue }
}

extension WorkOS.Event.ActionUserRegistrationDenied.Data {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userRegistration = "user_registration"
    }
}

extension WorkOS.Event.ActionUserRegistrationDenied.Data {
    public enum Verdict: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case deny = "Deny"
    }
}

extension WorkOS.Event.ActionUserRegistrationDenied {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.ActionUserRegistrationDenied {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case actionUserRegistrationDenied = "action.user_registration.denied"
    }
}

extension WorkOS.Event.ActionUserRegistrationDenied {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var actionEndpointId: String
        public var actionExecutionId: String
        public let type: WorkOS.Event.ActionUserRegistrationDenied.Data.TypeValue
        public let verdict: WorkOS.Event.ActionUserRegistrationDenied.Data.Verdict
        public var email: String
        public var organizationId: String?
        public var ipAddress: String?
        public var userAgent: String?

        public init(actionEndpointId: String, actionExecutionId: String, email: String, organizationId: String? = nil, ipAddress: String? = nil, userAgent: String? = nil) {
            self.actionEndpointId = actionEndpointId
            self.actionExecutionId = actionExecutionId
            self.email = email
            self.organizationId = organizationId
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.type = .userRegistration
            self.verdict = .deny
        }

        private init(
            actionEndpointId: String,
            actionExecutionId: String,
            type: WorkOS.Event.ActionUserRegistrationDenied.Data.TypeValue,
            verdict: WorkOS.Event.ActionUserRegistrationDenied.Data.Verdict,
            email: String,
            organizationId: String?,
            ipAddress: String?,
            userAgent: String?
        ) {
            self.actionEndpointId = actionEndpointId
            self.actionExecutionId = actionExecutionId
            self.type = type
            self.verdict = verdict
            self.email = email
            self.organizationId = organizationId
            self.ipAddress = ipAddress
            self.userAgent = userAgent
        }
    }
}

extension WorkOS.Event.AgentBlueprintCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentBlueprintCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentBlueprintCreated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentBlueprintCreated.Data.PermissionsEnforcement {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rbac": .rbac
            case "static": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rbac: "rbac"
        case .`static`: "static"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.AgentBlueprintCreated.Data.AllowedAuthMethods {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api_key": .apiKey
            case "mcp": .mcp
            case "ema": .ema
            case "agent_registration": .agentRegistration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apiKey: "api_key"
        case .mcp: "mcp"
        case .ema: "ema"
        case .agentRegistration: "agent_registration"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.AgentBlueprintCreated.Data.ScopedPermissions.InstanceTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "delegated": .delegated
            case "autonomous": .autonomous
            case "anonymous": .anonymous
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delegated: "delegated"
        case .autonomous: "autonomous"
        case .anonymous: "anonymous"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.AgentBlueprintCreated.Data.ScopedPermissions {
    public enum InstanceTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delegated
        case autonomous
        case anonymous
        case other(String)
    }
}

extension WorkOS.Event.AgentBlueprintCreated.Data.Connectors.ConnectionOwner {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .organization: "organization"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.AgentBlueprintCreated.Data.Connectors {
    public enum ConnectionOwner: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case organization
        case other(String)
    }
}

extension WorkOS.Event.AgentBlueprintCreated.Data.InvocableAs.InstanceTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "delegated": .delegated
            case "autonomous": .autonomous
            case "anonymous": .anonymous
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delegated: "delegated"
        case .autonomous: "autonomous"
        case .anonymous: "anonymous"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.AgentBlueprintCreated.Data.InvocableAs {
    public enum InstanceTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delegated
        case autonomous
        case anonymous
        case other(String)
    }
}

extension WorkOS.Event.AgentBlueprintCreated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentBlueprint = "agent_blueprint"
    }
}

extension WorkOS.Event.AgentBlueprintCreated.Data {
    public enum PermissionsEnforcement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rbac
        case `static`
        case other(String)
    }
}

extension WorkOS.Event.AgentBlueprintCreated.Data {
    public enum AllowedAuthMethods: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apiKey
        case mcp
        case ema
        case agentRegistration
        case other(String)
    }
}

extension WorkOS.Event.AgentBlueprintCreated.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScopedPermissions: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public var instanceTypes: [WorkOS.Event.AgentBlueprintCreated.Data.ScopedPermissions.InstanceTypes]

        public init(slug: String, instanceTypes: [WorkOS.Event.AgentBlueprintCreated.Data.ScopedPermissions.InstanceTypes]) {
            self.slug = slug
            self.instanceTypes = instanceTypes
        }
    }
}

extension WorkOS.Event.AgentBlueprintCreated.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Connectors: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public var connectionOwner: WorkOS.Event.AgentBlueprintCreated.Data.Connectors.ConnectionOwner

        public init(slug: String, connectionOwner: WorkOS.Event.AgentBlueprintCreated.Data.Connectors.ConnectionOwner) {
            self.slug = slug
            self.connectionOwner = connectionOwner
        }
    }
}

extension WorkOS.Event.AgentBlueprintCreated.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvocableBy: Hashable, Sendable, JSON.Coded {
        public var roleSlugs: [String]
        public var organizationIds: [String]

        public init(roleSlugs: [String], organizationIds: [String]) {
            self.roleSlugs = roleSlugs
            self.organizationIds = organizationIds
        }
    }
}

extension WorkOS.Event.AgentBlueprintCreated.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvocableAs: Hashable, Sendable, JSON.Coded {
        public var instanceTypes: [WorkOS.Event.AgentBlueprintCreated.Data.InvocableAs.InstanceTypes]

        public init(instanceTypes: [WorkOS.Event.AgentBlueprintCreated.Data.InvocableAs.InstanceTypes]) {
            self.instanceTypes = instanceTypes
        }
    }
}

extension WorkOS.Event.AgentBlueprintCreated.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionSettings: Hashable, Sendable, JSON.Coded {
        public var maxAgeSeconds: Double
        public var accessTokenTtlSeconds: Double
        public var refreshTokenTtlSeconds: Double

        public init(maxAgeSeconds: Double, accessTokenTtlSeconds: Double, refreshTokenTtlSeconds: Double) {
            self.maxAgeSeconds = maxAgeSeconds
            self.accessTokenTtlSeconds = accessTokenTtlSeconds
            self.refreshTokenTtlSeconds = refreshTokenTtlSeconds
        }
    }
}

extension WorkOS.Event.AgentBlueprintCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AgentBlueprintCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentBlueprintCreated = "agent.blueprint.created"
    }
}

extension WorkOS.Event.AgentBlueprintCreated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AgentBlueprintCreated.Data.Object
        public var id: String
        public var name: String
        public var permissions: [String]
        public var invocableBy: WorkOS.Event.AgentBlueprintCreated.Data.InvocableBy
        public var invocableAs: WorkOS.Event.AgentBlueprintCreated.Data.InvocableAs
        public var sessionSettings: WorkOS.Event.AgentBlueprintCreated.Data.SessionSettings
        public var createdAt: String
        public var updatedAt: String
        public var description: String?
        public var permissionsEnforcement: WorkOS.Event.AgentBlueprintCreated.Data.PermissionsEnforcement?
        public var allowedAuthMethods: [WorkOS.Event.AgentBlueprintCreated.Data.AllowedAuthMethods]?
        public var scopedPermissions: [WorkOS.Event.AgentBlueprintCreated.Data.ScopedPermissions]?
        public var connectors: [WorkOS.Event.AgentBlueprintCreated.Data.Connectors]?

        public init(
            id: String,
            name: String,
            permissions: [String],
            invocableBy: WorkOS.Event.AgentBlueprintCreated.Data.InvocableBy,
            invocableAs: WorkOS.Event.AgentBlueprintCreated.Data.InvocableAs,
            sessionSettings: WorkOS.Event.AgentBlueprintCreated.Data.SessionSettings,
            createdAt: String,
            updatedAt: String,
            description: String? = nil,
            permissionsEnforcement: WorkOS.Event.AgentBlueprintCreated.Data.PermissionsEnforcement? = nil,
            allowedAuthMethods: [WorkOS.Event.AgentBlueprintCreated.Data.AllowedAuthMethods]? = nil,
            scopedPermissions: [WorkOS.Event.AgentBlueprintCreated.Data.ScopedPermissions]? = nil,
            connectors: [WorkOS.Event.AgentBlueprintCreated.Data.Connectors]? = nil
        ) {
            self.id = id
            self.name = name
            self.permissions = permissions
            self.invocableBy = invocableBy
            self.invocableAs = invocableAs
            self.sessionSettings = sessionSettings
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.permissionsEnforcement = permissionsEnforcement
            self.allowedAuthMethods = allowedAuthMethods
            self.scopedPermissions = scopedPermissions
            self.connectors = connectors
            self.object = .agentBlueprint
        }

        private init(
            object: WorkOS.Event.AgentBlueprintCreated.Data.Object,
            id: String,
            name: String,
            permissions: [String],
            invocableBy: WorkOS.Event.AgentBlueprintCreated.Data.InvocableBy,
            invocableAs: WorkOS.Event.AgentBlueprintCreated.Data.InvocableAs,
            sessionSettings: WorkOS.Event.AgentBlueprintCreated.Data.SessionSettings,
            createdAt: String,
            updatedAt: String,
            description: String?,
            permissionsEnforcement: WorkOS.Event.AgentBlueprintCreated.Data.PermissionsEnforcement?,
            allowedAuthMethods: [WorkOS.Event.AgentBlueprintCreated.Data.AllowedAuthMethods]?,
            scopedPermissions: [WorkOS.Event.AgentBlueprintCreated.Data.ScopedPermissions]?,
            connectors: [WorkOS.Event.AgentBlueprintCreated.Data.Connectors]?
        ) {
            self.object = object
            self.id = id
            self.name = name
            self.permissions = permissions
            self.invocableBy = invocableBy
            self.invocableAs = invocableAs
            self.sessionSettings = sessionSettings
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.permissionsEnforcement = permissionsEnforcement
            self.allowedAuthMethods = allowedAuthMethods
            self.scopedPermissions = scopedPermissions
            self.connectors = connectors
        }
    }
}

extension WorkOS.Event.AgentBlueprintDeleted.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentBlueprintDeleted.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentBlueprintDeleted.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentBlueprintDeleted.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentBlueprint = "agent_blueprint"
    }
}

extension WorkOS.Event.AgentBlueprintDeleted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AgentBlueprintDeleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentBlueprintDeleted = "agent.blueprint.deleted"
    }
}

extension WorkOS.Event.AgentBlueprintDeleted {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AgentBlueprintDeleted.Data.Object
        public var id: String
        public var name: String
        public var createdAt: String
        public var updatedAt: String

        public init(id: String, name: String, createdAt: String, updatedAt: String) {
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.object = .agentBlueprint
        }

        private init(object: WorkOS.Event.AgentBlueprintDeleted.Data.Object, id: String, name: String, createdAt: String, updatedAt: String) {
            self.object = object
            self.id = id
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension WorkOS.Event.AgentBlueprintUpdated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentBlueprintUpdated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentBlueprintUpdated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentBlueprintUpdated.Data.PermissionsEnforcement {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "rbac": .rbac
            case "static": .`static`
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .rbac: "rbac"
        case .`static`: "static"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.AgentBlueprintUpdated.Data.AllowedAuthMethods {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api_key": .apiKey
            case "mcp": .mcp
            case "ema": .ema
            case "agent_registration": .agentRegistration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .apiKey: "api_key"
        case .mcp: "mcp"
        case .ema: "ema"
        case .agentRegistration: "agent_registration"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.AgentBlueprintUpdated.Data.ScopedPermissions.InstanceTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "delegated": .delegated
            case "autonomous": .autonomous
            case "anonymous": .anonymous
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delegated: "delegated"
        case .autonomous: "autonomous"
        case .anonymous: "anonymous"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.AgentBlueprintUpdated.Data.ScopedPermissions {
    public enum InstanceTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delegated
        case autonomous
        case anonymous
        case other(String)
    }
}

extension WorkOS.Event.AgentBlueprintUpdated.Data.Connectors.ConnectionOwner {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "user": .user
            case "organization": .organization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .user: "user"
        case .organization: "organization"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.AgentBlueprintUpdated.Data.Connectors {
    public enum ConnectionOwner: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case user
        case organization
        case other(String)
    }
}

extension WorkOS.Event.AgentBlueprintUpdated.Data.InvocableAs.InstanceTypes {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "delegated": .delegated
            case "autonomous": .autonomous
            case "anonymous": .anonymous
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delegated: "delegated"
        case .autonomous: "autonomous"
        case .anonymous: "anonymous"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.AgentBlueprintUpdated.Data.InvocableAs {
    public enum InstanceTypes: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delegated
        case autonomous
        case anonymous
        case other(String)
    }
}

extension WorkOS.Event.AgentBlueprintUpdated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentBlueprint = "agent_blueprint"
    }
}

extension WorkOS.Event.AgentBlueprintUpdated.Data {
    public enum PermissionsEnforcement: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case rbac
        case `static`
        case other(String)
    }
}

extension WorkOS.Event.AgentBlueprintUpdated.Data {
    public enum AllowedAuthMethods: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case apiKey
        case mcp
        case ema
        case agentRegistration
        case other(String)
    }
}

extension WorkOS.Event.AgentBlueprintUpdated.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScopedPermissions: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public var instanceTypes: [WorkOS.Event.AgentBlueprintUpdated.Data.ScopedPermissions.InstanceTypes]

        public init(slug: String, instanceTypes: [WorkOS.Event.AgentBlueprintUpdated.Data.ScopedPermissions.InstanceTypes]) {
            self.slug = slug
            self.instanceTypes = instanceTypes
        }
    }
}

extension WorkOS.Event.AgentBlueprintUpdated.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Connectors: Hashable, Sendable, JSON.Coded {
        public var slug: String
        public var connectionOwner: WorkOS.Event.AgentBlueprintUpdated.Data.Connectors.ConnectionOwner

        public init(slug: String, connectionOwner: WorkOS.Event.AgentBlueprintUpdated.Data.Connectors.ConnectionOwner) {
            self.slug = slug
            self.connectionOwner = connectionOwner
        }
    }
}

extension WorkOS.Event.AgentBlueprintUpdated.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvocableBy: Hashable, Sendable, JSON.Coded {
        public var roleSlugs: [String]
        public var organizationIds: [String]

        public init(roleSlugs: [String], organizationIds: [String]) {
            self.roleSlugs = roleSlugs
            self.organizationIds = organizationIds
        }
    }
}

extension WorkOS.Event.AgentBlueprintUpdated.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvocableAs: Hashable, Sendable, JSON.Coded {
        public var instanceTypes: [WorkOS.Event.AgentBlueprintUpdated.Data.InvocableAs.InstanceTypes]

        public init(instanceTypes: [WorkOS.Event.AgentBlueprintUpdated.Data.InvocableAs.InstanceTypes]) {
            self.instanceTypes = instanceTypes
        }
    }
}

extension WorkOS.Event.AgentBlueprintUpdated.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionSettings: Hashable, Sendable, JSON.Coded {
        public var maxAgeSeconds: Double
        public var accessTokenTtlSeconds: Double
        public var refreshTokenTtlSeconds: Double

        public init(maxAgeSeconds: Double, accessTokenTtlSeconds: Double, refreshTokenTtlSeconds: Double) {
            self.maxAgeSeconds = maxAgeSeconds
            self.accessTokenTtlSeconds = accessTokenTtlSeconds
            self.refreshTokenTtlSeconds = refreshTokenTtlSeconds
        }
    }
}

extension WorkOS.Event.AgentBlueprintUpdated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AgentBlueprintUpdated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentBlueprintUpdated = "agent.blueprint.updated"
    }
}

extension WorkOS.Event.AgentBlueprintUpdated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AgentBlueprintUpdated.Data.Object
        public var id: String
        public var name: String
        public var permissions: [String]
        public var invocableBy: WorkOS.Event.AgentBlueprintUpdated.Data.InvocableBy
        public var invocableAs: WorkOS.Event.AgentBlueprintUpdated.Data.InvocableAs
        public var sessionSettings: WorkOS.Event.AgentBlueprintUpdated.Data.SessionSettings
        public var createdAt: String
        public var updatedAt: String
        public var description: String?
        public var permissionsEnforcement: WorkOS.Event.AgentBlueprintUpdated.Data.PermissionsEnforcement?
        public var allowedAuthMethods: [WorkOS.Event.AgentBlueprintUpdated.Data.AllowedAuthMethods]?
        public var scopedPermissions: [WorkOS.Event.AgentBlueprintUpdated.Data.ScopedPermissions]?
        public var connectors: [WorkOS.Event.AgentBlueprintUpdated.Data.Connectors]?

        public init(
            id: String,
            name: String,
            permissions: [String],
            invocableBy: WorkOS.Event.AgentBlueprintUpdated.Data.InvocableBy,
            invocableAs: WorkOS.Event.AgentBlueprintUpdated.Data.InvocableAs,
            sessionSettings: WorkOS.Event.AgentBlueprintUpdated.Data.SessionSettings,
            createdAt: String,
            updatedAt: String,
            description: String? = nil,
            permissionsEnforcement: WorkOS.Event.AgentBlueprintUpdated.Data.PermissionsEnforcement? = nil,
            allowedAuthMethods: [WorkOS.Event.AgentBlueprintUpdated.Data.AllowedAuthMethods]? = nil,
            scopedPermissions: [WorkOS.Event.AgentBlueprintUpdated.Data.ScopedPermissions]? = nil,
            connectors: [WorkOS.Event.AgentBlueprintUpdated.Data.Connectors]? = nil
        ) {
            self.id = id
            self.name = name
            self.permissions = permissions
            self.invocableBy = invocableBy
            self.invocableAs = invocableAs
            self.sessionSettings = sessionSettings
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.permissionsEnforcement = permissionsEnforcement
            self.allowedAuthMethods = allowedAuthMethods
            self.scopedPermissions = scopedPermissions
            self.connectors = connectors
            self.object = .agentBlueprint
        }

        private init(
            object: WorkOS.Event.AgentBlueprintUpdated.Data.Object,
            id: String,
            name: String,
            permissions: [String],
            invocableBy: WorkOS.Event.AgentBlueprintUpdated.Data.InvocableBy,
            invocableAs: WorkOS.Event.AgentBlueprintUpdated.Data.InvocableAs,
            sessionSettings: WorkOS.Event.AgentBlueprintUpdated.Data.SessionSettings,
            createdAt: String,
            updatedAt: String,
            description: String?,
            permissionsEnforcement: WorkOS.Event.AgentBlueprintUpdated.Data.PermissionsEnforcement?,
            allowedAuthMethods: [WorkOS.Event.AgentBlueprintUpdated.Data.AllowedAuthMethods]?,
            scopedPermissions: [WorkOS.Event.AgentBlueprintUpdated.Data.ScopedPermissions]?,
            connectors: [WorkOS.Event.AgentBlueprintUpdated.Data.Connectors]?
        ) {
            self.object = object
            self.id = id
            self.name = name
            self.permissions = permissions
            self.invocableBy = invocableBy
            self.invocableAs = invocableAs
            self.sessionSettings = sessionSettings
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.permissionsEnforcement = permissionsEnforcement
            self.allowedAuthMethods = allowedAuthMethods
            self.scopedPermissions = scopedPermissions
            self.connectors = connectors
        }
    }
}

extension WorkOS.Event.AgentIdentityDeleted.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentIdentityDeleted.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentIdentityDeleted.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentIdentityDeleted.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentIdentity = "agent_identity"
    }
}

extension WorkOS.Event.AgentIdentityDeleted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AgentIdentityDeleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentIdentityDeleted = "agent.identity.deleted"
    }
}

extension WorkOS.Event.AgentIdentityDeleted {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AgentIdentityDeleted.Data.Object
        public var id: String
        public var environmentId: String
        public var deletedAt: String

        public init(id: String, environmentId: String, deletedAt: String) {
            self.id = id
            self.environmentId = environmentId
            self.deletedAt = deletedAt
            self.object = .agentIdentity
        }

        private init(object: WorkOS.Event.AgentIdentityDeleted.Data.Object, id: String, environmentId: String, deletedAt: String) {
            self.object = object
            self.id = id
            self.environmentId = environmentId
            self.deletedAt = deletedAt
        }
    }
}

extension WorkOS.Event.AgentIdentityMerged.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentIdentityMerged.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentIdentityMerged.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentIdentityMerged.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentIdentityMerge = "agent_identity_merge"
    }
}

extension WorkOS.Event.AgentIdentityMerged {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AgentIdentityMerged {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentIdentityMerged = "agent.identity.merged"
    }
}

extension WorkOS.Event.AgentIdentityMerged {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AgentIdentityMerged.Data.Object
        public var fromAgentIdentityId: String
        public var toAgentIdentityId: String
        public var agentRegistrationId: String
        public var environmentId: String
        public var mergedAt: String

        public init(fromAgentIdentityId: String, toAgentIdentityId: String, agentRegistrationId: String, environmentId: String, mergedAt: String) {
            self.fromAgentIdentityId = fromAgentIdentityId
            self.toAgentIdentityId = toAgentIdentityId
            self.agentRegistrationId = agentRegistrationId
            self.environmentId = environmentId
            self.mergedAt = mergedAt
            self.object = .agentIdentityMerge
        }

        private init(
            object: WorkOS.Event.AgentIdentityMerged.Data.Object,
            fromAgentIdentityId: String,
            toAgentIdentityId: String,
            agentRegistrationId: String,
            environmentId: String,
            mergedAt: String
        ) {
            self.object = object
            self.fromAgentIdentityId = fromAgentIdentityId
            self.toAgentIdentityId = toAgentIdentityId
            self.agentRegistrationId = agentRegistrationId
            self.environmentId = environmentId
            self.mergedAt = mergedAt
        }
    }
}

extension WorkOS.Event.AgentInstanceCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentInstanceCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentInstanceCreated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentInstanceCreated.Data.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "delegated": .delegated
            case "autonomous": .autonomous
            case "anonymous": .anonymous
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delegated: "delegated"
        case .autonomous: "autonomous"
        case .anonymous: "anonymous"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.AgentInstanceCreated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentInstance = "agent_instance"
    }
}

extension WorkOS.Event.AgentInstanceCreated.Data {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delegated
        case autonomous
        case anonymous
        case other(String)
    }
}

extension WorkOS.Event.AgentInstanceCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AgentInstanceCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentInstanceCreated = "agent.instance.created"
    }
}

extension WorkOS.Event.AgentInstanceCreated {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AgentInstanceCreated.Data.Object
        public var id: String
        public var agentBlueprintId: String
        public var organizationId: String
        public var type: WorkOS.Event.AgentInstanceCreated.Data.TypeValue
        public var createdAt: String
        public var updatedAt: String
        public var organizationMembershipId: String?

        public init(
            id: String,
            agentBlueprintId: String,
            organizationId: String,
            type: WorkOS.Event.AgentInstanceCreated.Data.TypeValue,
            createdAt: String,
            updatedAt: String,
            organizationMembershipId: String? = nil
        ) {
            self.id = id
            self.agentBlueprintId = agentBlueprintId
            self.organizationId = organizationId
            self.type = type
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.organizationMembershipId = organizationMembershipId
            self.object = .agentInstance
        }

        private init(
            object: WorkOS.Event.AgentInstanceCreated.Data.Object,
            id: String,
            agentBlueprintId: String,
            organizationId: String,
            type: WorkOS.Event.AgentInstanceCreated.Data.TypeValue,
            createdAt: String,
            updatedAt: String,
            organizationMembershipId: String?
        ) {
            self.object = object
            self.id = id
            self.agentBlueprintId = agentBlueprintId
            self.organizationId = organizationId
            self.type = type
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.organizationMembershipId = organizationMembershipId
        }
    }
}

extension WorkOS.Event.AgentInstanceDeleted.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentInstanceDeleted.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentInstanceDeleted.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentInstanceDeleted.Data.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "delegated": .delegated
            case "autonomous": .autonomous
            case "anonymous": .anonymous
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .delegated: "delegated"
        case .autonomous: "autonomous"
        case .anonymous: "anonymous"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.AgentInstanceDeleted.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentInstance = "agent_instance"
    }
}

extension WorkOS.Event.AgentInstanceDeleted.Data {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case delegated
        case autonomous
        case anonymous
        case other(String)
    }
}

extension WorkOS.Event.AgentInstanceDeleted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AgentInstanceDeleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentInstanceDeleted = "agent.instance.deleted"
    }
}

extension WorkOS.Event.AgentInstanceDeleted {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AgentInstanceDeleted.Data.Object
        public var id: String
        public var agentBlueprintId: String
        public var organizationId: String
        public var type: WorkOS.Event.AgentInstanceDeleted.Data.TypeValue
        public var createdAt: String
        public var updatedAt: String
        public var organizationMembershipId: String?

        public init(
            id: String,
            agentBlueprintId: String,
            organizationId: String,
            type: WorkOS.Event.AgentInstanceDeleted.Data.TypeValue,
            createdAt: String,
            updatedAt: String,
            organizationMembershipId: String? = nil
        ) {
            self.id = id
            self.agentBlueprintId = agentBlueprintId
            self.organizationId = organizationId
            self.type = type
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.organizationMembershipId = organizationMembershipId
            self.object = .agentInstance
        }

        private init(
            object: WorkOS.Event.AgentInstanceDeleted.Data.Object,
            id: String,
            agentBlueprintId: String,
            organizationId: String,
            type: WorkOS.Event.AgentInstanceDeleted.Data.TypeValue,
            createdAt: String,
            updatedAt: String,
            organizationMembershipId: String?
        ) {
            self.object = object
            self.id = id
            self.agentBlueprintId = agentBlueprintId
            self.organizationId = organizationId
            self.type = type
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.organizationMembershipId = organizationMembershipId
        }
    }
}

extension WorkOS.Event.AgentInstanceSessionCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentInstanceSessionCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentInstanceSessionCreated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentInstanceSessionCreated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentInstanceSession = "agent_instance_session"
    }
}

extension WorkOS.Event.AgentInstanceSessionCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AgentInstanceSessionCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentInstanceSessionCreated = "agent.instance.session.created"
    }
}

extension WorkOS.Event.AgentInstanceSessionCreated {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AgentInstanceSessionCreated.Data.Object
        public var id: String
        public var agentInstanceId: String
        public var organizationId: String
        public var expiresAt: String
        public var createdAt: String
        public var updatedAt: String
        public var permissionSlugs: [String]
        public var revokedAt: String?

        public init(id: String, agentInstanceId: String, organizationId: String, expiresAt: String, createdAt: String, updatedAt: String, permissionSlugs: [String], revokedAt: String? = nil) {
            self.id = id
            self.agentInstanceId = agentInstanceId
            self.organizationId = organizationId
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.permissionSlugs = permissionSlugs
            self.revokedAt = revokedAt
            self.object = .agentInstanceSession
        }

        private init(
            object: WorkOS.Event.AgentInstanceSessionCreated.Data.Object,
            id: String,
            agentInstanceId: String,
            organizationId: String,
            expiresAt: String,
            createdAt: String,
            updatedAt: String,
            permissionSlugs: [String],
            revokedAt: String?
        ) {
            self.object = object
            self.id = id
            self.agentInstanceId = agentInstanceId
            self.organizationId = organizationId
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.permissionSlugs = permissionSlugs
            self.revokedAt = revokedAt
        }
    }
}

extension WorkOS.Event.AgentInstanceSessionRevoked.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentInstanceSessionRevoked.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentInstanceSessionRevoked.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentInstanceSessionRevoked.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentInstanceSession = "agent_instance_session"
    }
}

extension WorkOS.Event.AgentInstanceSessionRevoked {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AgentInstanceSessionRevoked {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentInstanceSessionRevoked = "agent.instance.session.revoked"
    }
}

extension WorkOS.Event.AgentInstanceSessionRevoked {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AgentInstanceSessionRevoked.Data.Object
        public var id: String
        public var agentInstanceId: String
        public var organizationId: String
        public var expiresAt: String
        public var createdAt: String
        public var updatedAt: String
        public var revokedAt: String?

        public init(id: String, agentInstanceId: String, organizationId: String, expiresAt: String, createdAt: String, updatedAt: String, revokedAt: String? = nil) {
            self.id = id
            self.agentInstanceId = agentInstanceId
            self.organizationId = organizationId
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.revokedAt = revokedAt
            self.object = .agentInstanceSession
        }

        private init(
            object: WorkOS.Event.AgentInstanceSessionRevoked.Data.Object,
            id: String,
            agentInstanceId: String,
            organizationId: String,
            expiresAt: String,
            createdAt: String,
            updatedAt: String,
            revokedAt: String?
        ) {
            self.object = object
            self.id = id
            self.agentInstanceId = agentInstanceId
            self.organizationId = organizationId
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.revokedAt = revokedAt
        }
    }
}

extension WorkOS.Event.AgentRegistrationClaimAttemptCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentRegistrationClaimAttemptCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentRegistrationClaimAttemptCreated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentRegistrationClaimAttemptCreated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentRegistrationClaimAttempt = "agent_registration_claim_attempt"
    }
}

extension WorkOS.Event.AgentRegistrationClaimAttemptCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AgentRegistrationClaimAttemptCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentRegistrationClaimAttemptCreated = "agent.registration.claim.attempt.created"
    }
}

extension WorkOS.Event.AgentRegistrationClaimAttemptCreated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AgentRegistrationClaimAttemptCreated.Data.Object
        public var id: String
        public var agentRegistrationId: String
        public var agentRegistrationClaimId: String
        public var loginHint: String
        public var expiresAt: String
        public var createdAt: String
        public var updatedAt: String

        public init(id: String, agentRegistrationId: String, agentRegistrationClaimId: String, loginHint: String, expiresAt: String, createdAt: String, updatedAt: String) {
            self.id = id
            self.agentRegistrationId = agentRegistrationId
            self.agentRegistrationClaimId = agentRegistrationClaimId
            self.loginHint = loginHint
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.object = .agentRegistrationClaimAttempt
        }

        private init(
            object: WorkOS.Event.AgentRegistrationClaimAttemptCreated.Data.Object,
            id: String,
            agentRegistrationId: String,
            agentRegistrationClaimId: String,
            loginHint: String,
            expiresAt: String,
            createdAt: String,
            updatedAt: String
        ) {
            self.object = object
            self.id = id
            self.agentRegistrationId = agentRegistrationId
            self.agentRegistrationClaimId = agentRegistrationClaimId
            self.loginHint = loginHint
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension WorkOS.Event.AgentRegistrationClaimCompleted.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentRegistrationClaimCompleted.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentRegistrationClaimCompleted.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentRegistrationClaimCompleted.Data.ClaimedBy.OrganizationId {
    public static var coder: WorkOS.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .any(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .any(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension WorkOS.Event.AgentRegistrationClaimCompleted.Data.ClaimedBy {
    public enum OrganizationId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case any(String)
        case other(JSON)
    }
}

extension WorkOS.Event.AgentRegistrationClaimCompleted.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentRegistrationClaim = "agent_registration_claim"
    }
}

extension WorkOS.Event.AgentRegistrationClaimCompleted.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ClaimedBy: Hashable, Sendable, JSON.Coded {
        public var userId: String
        public var organizationId: WorkOS.Event.AgentRegistrationClaimCompleted.Data.ClaimedBy.OrganizationId

        public init(userId: String, organizationId: WorkOS.Event.AgentRegistrationClaimCompleted.Data.ClaimedBy.OrganizationId) {
            self.userId = userId
            self.organizationId = organizationId
        }
    }
}

extension WorkOS.Event.AgentRegistrationClaimCompleted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AgentRegistrationClaimCompleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentRegistrationClaimCompleted = "agent.registration.claim.completed"
    }
}

extension WorkOS.Event.AgentRegistrationClaimCompleted {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AgentRegistrationClaimCompleted.Data.Object
        public var id: String
        public var agentRegistrationId: String
        public var completedByAttemptId: String
        public var claimedBy: WorkOS.Event.AgentRegistrationClaimCompleted.Data.ClaimedBy
        public var completedAt: String
        public var createdAt: String
        public var updatedAt: String
        public var organizationId: String?
        public var agentIdentityId: String?
        public var agentIdentityMerged: Bool?

        public init(
            id: String,
            agentRegistrationId: String,
            completedByAttemptId: String,
            claimedBy: WorkOS.Event.AgentRegistrationClaimCompleted.Data.ClaimedBy,
            completedAt: String,
            createdAt: String,
            updatedAt: String,
            organizationId: String? = nil,
            agentIdentityId: String? = nil,
            agentIdentityMerged: Bool? = nil
        ) {
            self.id = id
            self.agentRegistrationId = agentRegistrationId
            self.completedByAttemptId = completedByAttemptId
            self.claimedBy = claimedBy
            self.completedAt = completedAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.organizationId = organizationId
            self.agentIdentityId = agentIdentityId
            self.agentIdentityMerged = agentIdentityMerged
            self.object = .agentRegistrationClaim
        }

        private init(
            object: WorkOS.Event.AgentRegistrationClaimCompleted.Data.Object,
            id: String,
            agentRegistrationId: String,
            completedByAttemptId: String,
            claimedBy: WorkOS.Event.AgentRegistrationClaimCompleted.Data.ClaimedBy,
            completedAt: String,
            createdAt: String,
            updatedAt: String,
            organizationId: String?,
            agentIdentityId: String?,
            agentIdentityMerged: Bool?
        ) {
            self.object = object
            self.id = id
            self.agentRegistrationId = agentRegistrationId
            self.completedByAttemptId = completedByAttemptId
            self.claimedBy = claimedBy
            self.completedAt = completedAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.organizationId = organizationId
            self.agentIdentityId = agentIdentityId
            self.agentIdentityMerged = agentIdentityMerged
        }
    }
}

extension WorkOS.Event.AgentRegistrationCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentRegistrationCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentRegistrationCreated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentRegistrationCreated.Data.AgentIdentity.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentRegistrationCreated.Data.AgentIdentity.UserlandUserId {
    public static var coder: WorkOS.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .any(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .any(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension WorkOS.Event.AgentRegistrationCreated.Data.AgentIdentity {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentIdentity = "agent_identity"
    }
}

extension WorkOS.Event.AgentRegistrationCreated.Data.AgentIdentity {
    public enum UserlandUserId: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case any(String)
        case other(JSON)
    }
}

extension WorkOS.Event.AgentRegistrationCreated.Data.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "unverified": .unverified
            case "verified": .verified
            case "expired": .expired
            case "revoked": .revoked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .unverified: "unverified"
        case .verified: "verified"
        case .expired: "expired"
        case .revoked: "revoked"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.AgentRegistrationCreated.Data.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "anonymous": .anonymous
            case "service_auth": .serviceAuth
            case "identity_assertion": .identityAssertion
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .anonymous: "anonymous"
        case .serviceAuth: "service_auth"
        case .identityAssertion: "identity_assertion"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.AgentRegistrationCreated.Data.Method {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "anonymous": .anonymous
            case "service_auth": .serviceAuth
            case "id_jag": .idJag
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .anonymous: "anonymous"
        case .serviceAuth: "service_auth"
        case .idJag: "id_jag"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.AgentRegistrationCreated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentRegistration = "agent_registration"
    }
}

extension WorkOS.Event.AgentRegistrationCreated.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentIdentity: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AgentRegistrationCreated.Data.AgentIdentity.Object
        public var id: String
        public var userlandUserId: WorkOS.Event.AgentRegistrationCreated.Data.AgentIdentity.UserlandUserId

        public init(id: String, userlandUserId: WorkOS.Event.AgentRegistrationCreated.Data.AgentIdentity.UserlandUserId) {
            self.id = id
            self.userlandUserId = userlandUserId
            self.object = .agentIdentity
        }

        private init(object: WorkOS.Event.AgentRegistrationCreated.Data.AgentIdentity.Object, id: String, userlandUserId: WorkOS.Event.AgentRegistrationCreated.Data.AgentIdentity.UserlandUserId) {
            self.object = object
            self.id = id
            self.userlandUserId = userlandUserId
        }
    }
}

extension WorkOS.Event.AgentRegistrationCreated.Data {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case unverified
        case verified
        case expired
        case revoked
        case other(String)
    }
}

extension WorkOS.Event.AgentRegistrationCreated.Data {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anonymous
        case serviceAuth
        case identityAssertion
        case other(String)
    }
}

extension WorkOS.Event.AgentRegistrationCreated.Data {
    public enum Method: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case anonymous
        case serviceAuth
        case idJag
        case other(String)
    }
}

extension WorkOS.Event.AgentRegistrationCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AgentRegistrationCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentRegistrationCreated = "agent.registration.created"
    }
}

extension WorkOS.Event.AgentRegistrationCreated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AgentRegistrationCreated.Data.Object
        public var id: String
        public var agentIdentity: WorkOS.Event.AgentRegistrationCreated.Data.AgentIdentity
        public var organizationId: String
        public var status: WorkOS.Event.AgentRegistrationCreated.Data.Status
        public var kind: WorkOS.Event.AgentRegistrationCreated.Data.Kind
        public var method: WorkOS.Event.AgentRegistrationCreated.Data.Method
        public var createdAt: String
        public var updatedAt: String

        public init(
            id: String,
            agentIdentity: WorkOS.Event.AgentRegistrationCreated.Data.AgentIdentity,
            organizationId: String,
            status: WorkOS.Event.AgentRegistrationCreated.Data.Status,
            kind: WorkOS.Event.AgentRegistrationCreated.Data.Kind,
            method: WorkOS.Event.AgentRegistrationCreated.Data.Method,
            createdAt: String,
            updatedAt: String
        ) {
            self.id = id
            self.agentIdentity = agentIdentity
            self.organizationId = organizationId
            self.status = status
            self.kind = kind
            self.method = method
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.object = .agentRegistration
        }

        private init(
            object: WorkOS.Event.AgentRegistrationCreated.Data.Object,
            id: String,
            agentIdentity: WorkOS.Event.AgentRegistrationCreated.Data.AgentIdentity,
            organizationId: String,
            status: WorkOS.Event.AgentRegistrationCreated.Data.Status,
            kind: WorkOS.Event.AgentRegistrationCreated.Data.Kind,
            method: WorkOS.Event.AgentRegistrationCreated.Data.Method,
            createdAt: String,
            updatedAt: String
        ) {
            self.object = object
            self.id = id
            self.agentIdentity = agentIdentity
            self.organizationId = organizationId
            self.status = status
            self.kind = kind
            self.method = method
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension WorkOS.Event.AgentRegistrationCredentialIssued.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentRegistrationCredentialIssued.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentRegistrationCredentialIssued.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentRegistrationCredentialIssued.Data.Detail.ApiKey.Kind {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentRegistrationCredentialIssued.Data.Detail.ApiKey {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiKey = "api_key"
    }
}

extension WorkOS.Event.AgentRegistrationCredentialIssued.Data.Detail.AccessToken.Kind {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentRegistrationCredentialIssued.Data.Detail.AccessToken.ExpiresAt {
    public static var coder: WorkOS.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isString {
                    do throws(JSON.Error) {
                        return .text(try String.coder.parse(json: json))
                    } catch {}
                }
                if json.isString { return .any(try String.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .text(let value): try String.coder.json(value)
                case .any(let value): try String.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension WorkOS.Event.AgentRegistrationCredentialIssued.Data.Detail.AccessToken {
    public enum Kind: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accessToken = "access_token"
    }
}

extension WorkOS.Event.AgentRegistrationCredentialIssued.Data.Detail.AccessToken {
    public enum ExpiresAt: Hashable, Sendable, JSON.Coded {
        indirect case text(String)
        indirect case any(String)
        case other(JSON)
    }
}

extension WorkOS.Event.AgentRegistrationCredentialIssued.Data.Detail {
    public static var coder: WorkOS.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["kind"] == .string("access_token") { return .accessToken(try WorkOS.Event.AgentRegistrationCredentialIssued.Data.Detail.AccessToken.coder.parse(json: json)) }
                if json.isObject && json["kind"] == .string("api_key") { return .apiKey(try WorkOS.Event.AgentRegistrationCredentialIssued.Data.Detail.ApiKey.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .apiKey(let value): try WorkOS.Event.AgentRegistrationCredentialIssued.Data.Detail.ApiKey.coder.json(value)
                case .accessToken(let value): try WorkOS.Event.AgentRegistrationCredentialIssued.Data.Detail.AccessToken.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension WorkOS.Event.AgentRegistrationCredentialIssued.Data.Detail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKey: Hashable, Sendable, JSON.Coded {
        public let kind: WorkOS.Event.AgentRegistrationCredentialIssued.Data.Detail.ApiKey.Kind
        public var apiKeyId: String

        public init(apiKeyId: String) {
            self.apiKeyId = apiKeyId
            self.kind = .apiKey
        }

        private init(kind: WorkOS.Event.AgentRegistrationCredentialIssued.Data.Detail.ApiKey.Kind, apiKeyId: String) {
            self.kind = kind
            self.apiKeyId = apiKeyId
        }
    }
}

extension WorkOS.Event.AgentRegistrationCredentialIssued.Data.Detail {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AccessToken: Hashable, Sendable, JSON.Coded {
        public let kind: WorkOS.Event.AgentRegistrationCredentialIssued.Data.Detail.AccessToken.Kind
        public var jti: String
        public var expiresAt: WorkOS.Event.AgentRegistrationCredentialIssued.Data.Detail.AccessToken.ExpiresAt

        public init(jti: String, expiresAt: WorkOS.Event.AgentRegistrationCredentialIssued.Data.Detail.AccessToken.ExpiresAt) {
            self.jti = jti
            self.expiresAt = expiresAt
            self.kind = .accessToken
        }

        private init(
            kind: WorkOS.Event.AgentRegistrationCredentialIssued.Data.Detail.AccessToken.Kind,
            jti: String,
            expiresAt: WorkOS.Event.AgentRegistrationCredentialIssued.Data.Detail.AccessToken.ExpiresAt
        ) {
            self.kind = kind
            self.jti = jti
            self.expiresAt = expiresAt
        }
    }
}

extension WorkOS.Event.AgentRegistrationCredentialIssued.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentRegistrationCredential = "agent_registration_credential"
    }
}

extension WorkOS.Event.AgentRegistrationCredentialIssued.Data {
    public enum Detail: Hashable, Sendable, JSON.Coded {
        indirect case apiKey(WorkOS.Event.AgentRegistrationCredentialIssued.Data.Detail.ApiKey)
        indirect case accessToken(WorkOS.Event.AgentRegistrationCredentialIssued.Data.Detail.AccessToken)
        case other(JSON)
    }
}

extension WorkOS.Event.AgentRegistrationCredentialIssued {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AgentRegistrationCredentialIssued {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentRegistrationCredentialIssued = "agent.registration.credential.issued"
    }
}

extension WorkOS.Event.AgentRegistrationCredentialIssued {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AgentRegistrationCredentialIssued.Data.Object
        public var id: String
        public var agentRegistrationId: String
        public var detail: WorkOS.Event.AgentRegistrationCredentialIssued.Data.Detail
        public var createdAt: String
        public var updatedAt: String

        public init(id: String, agentRegistrationId: String, detail: WorkOS.Event.AgentRegistrationCredentialIssued.Data.Detail, createdAt: String, updatedAt: String) {
            self.id = id
            self.agentRegistrationId = agentRegistrationId
            self.detail = detail
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.object = .agentRegistrationCredential
        }

        private init(
            object: WorkOS.Event.AgentRegistrationCredentialIssued.Data.Object,
            id: String,
            agentRegistrationId: String,
            detail: WorkOS.Event.AgentRegistrationCredentialIssued.Data.Detail,
            createdAt: String,
            updatedAt: String
        ) {
            self.object = object
            self.id = id
            self.agentRegistrationId = agentRegistrationId
            self.detail = detail
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension WorkOS.Event.AgentRegistrationDeleted.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentRegistrationDeleted.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentRegistrationDeleted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AgentRegistrationDeleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentRegistrationDeleted = "agent.registration.deleted"
    }
}

extension WorkOS.Event.AgentRegistrationDeleted {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var agentRegistrationId: String

        public init(agentRegistrationId: String) {
            self.agentRegistrationId = agentRegistrationId
        }
    }
}

extension WorkOS.Event.AgentRegistrationExpired.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentRegistrationExpired.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentRegistrationExpired {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AgentRegistrationExpired {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentRegistrationExpired = "agent.registration.expired"
    }
}

extension WorkOS.Event.AgentRegistrationExpired {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var agentRegistrationId: String

        public init(agentRegistrationId: String) {
            self.agentRegistrationId = agentRegistrationId
        }
    }
}

extension WorkOS.Event.AgentRegistrationOrganizationSwitched.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentRegistrationOrganizationSwitched.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentRegistrationOrganizationSwitched {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AgentRegistrationOrganizationSwitched {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentRegistrationOrganizationSwitched = "agent.registration.organization.switched"
    }
}

extension WorkOS.Event.AgentRegistrationOrganizationSwitched {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var agentRegistrationId: String
        public var fromOrganizationId: String
        public var toOrganizationId: String

        public init(agentRegistrationId: String, fromOrganizationId: String, toOrganizationId: String) {
            self.agentRegistrationId = agentRegistrationId
            self.fromOrganizationId = fromOrganizationId
            self.toOrganizationId = toOrganizationId
        }
    }
}

extension WorkOS.Event.AgentRegistrationRefreshed.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentRegistrationRefreshed.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentRegistrationRefreshed {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AgentRegistrationRefreshed {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentRegistrationRefreshed = "agent.registration.refreshed"
    }
}

extension WorkOS.Event.AgentRegistrationRefreshed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var agentRegistrationId: String

        public init(agentRegistrationId: String) {
            self.agentRegistrationId = agentRegistrationId
        }
    }
}

extension WorkOS.Event.AgentRegistrationRevoked.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentRegistrationRevoked.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AgentRegistrationRevoked {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AgentRegistrationRevoked {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case agentRegistrationRevoked = "agent.registration.revoked"
    }
}

extension WorkOS.Event.AgentRegistrationRevoked {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var agentRegistrationId: String

        public init(agentRegistrationId: String) {
            self.agentRegistrationId = agentRegistrationId
        }
    }
}

extension WorkOS.Event.ApiKeyCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ApiKeyCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.ApiKeyCreated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ApiKeyCreated.Data.Owner.Organization.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.Event.ApiKeyCreated.Data.Owner.Organization {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organization
    }
}

extension WorkOS.Event.ApiKeyCreated.Data.Owner.User.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.Event.ApiKeyCreated.Data.Owner.User {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension WorkOS.Event.ApiKeyCreated.Data.Owner {
    public static var coder: WorkOS.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("user") { return .user(try WorkOS.Event.ApiKeyCreated.Data.Owner.User.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("organization") { return .organization(try WorkOS.Event.ApiKeyCreated.Data.Owner.Organization.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .organization(let value): try WorkOS.Event.ApiKeyCreated.Data.Owner.Organization.coder.json(value)
                case .user(let value): try WorkOS.Event.ApiKeyCreated.Data.Owner.User.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension WorkOS.Event.ApiKeyCreated.Data.Owner {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Organization: Hashable, Sendable, JSON.Coded {
        public let type: WorkOS.Event.ApiKeyCreated.Data.Owner.Organization.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .organization
        }

        private init(type: WorkOS.Event.ApiKeyCreated.Data.Owner.Organization.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension WorkOS.Event.ApiKeyCreated.Data.Owner {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public let type: WorkOS.Event.ApiKeyCreated.Data.Owner.User.TypeValue
        public var id: String
        public var organizationId: String

        public init(id: String, organizationId: String) {
            self.id = id
            self.organizationId = organizationId
            self.type = .user
        }

        private init(type: WorkOS.Event.ApiKeyCreated.Data.Owner.User.TypeValue, id: String, organizationId: String) {
            self.type = type
            self.id = id
            self.organizationId = organizationId
        }
    }
}

extension WorkOS.Event.ApiKeyCreated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiKey = "api_key"
    }
}

extension WorkOS.Event.ApiKeyCreated.Data {
    public enum Owner: Hashable, Sendable, JSON.Coded {
        indirect case organization(WorkOS.Event.ApiKeyCreated.Data.Owner.Organization)
        indirect case user(WorkOS.Event.ApiKeyCreated.Data.Owner.User)
        case other(JSON)
    }
}

extension WorkOS.Event.ApiKeyCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.ApiKeyCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiKeyCreated = "api_key.created"
    }
}

extension WorkOS.Event.ApiKeyCreated {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ApiKeyCreated.Data.Object
        public var id: String
        public var owner: WorkOS.Event.ApiKeyCreated.Data.Owner
        public var name: String
        public var obfuscatedValue: String
        public var permissions: [String]
        public var createdAt: String
        public var updatedAt: String
        public var lastUsedAt: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            owner: WorkOS.Event.ApiKeyCreated.Data.Owner,
            name: String,
            obfuscatedValue: String,
            permissions: [String],
            createdAt: String,
            updatedAt: String,
            lastUsedAt: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.owner = owner
            self.name = name
            self.obfuscatedValue = obfuscatedValue
            self.permissions = permissions
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.lastUsedAt = lastUsedAt
            self.expiresAt = expiresAt
            self.object = .apiKey
        }

        private init(
            object: WorkOS.Event.ApiKeyCreated.Data.Object,
            id: String,
            owner: WorkOS.Event.ApiKeyCreated.Data.Owner,
            name: String,
            obfuscatedValue: String,
            permissions: [String],
            createdAt: String,
            updatedAt: String,
            lastUsedAt: String?,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.object = object
            self.id = id
            self.owner = owner
            self.name = name
            self.obfuscatedValue = obfuscatedValue
            self.permissions = permissions
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.lastUsedAt = lastUsedAt
            self.expiresAt = expiresAt
        }
    }
}

extension WorkOS.Event.ApiKeyRevoked.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ApiKeyRevoked.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.ApiKeyRevoked.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ApiKeyRevoked.Data.Owner.Organization.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.Event.ApiKeyRevoked.Data.Owner.Organization {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organization
    }
}

extension WorkOS.Event.ApiKeyRevoked.Data.Owner.User.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.Event.ApiKeyRevoked.Data.Owner.User {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension WorkOS.Event.ApiKeyRevoked.Data.Owner {
    public static var coder: WorkOS.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("user") { return .user(try WorkOS.Event.ApiKeyRevoked.Data.Owner.User.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("organization") { return .organization(try WorkOS.Event.ApiKeyRevoked.Data.Owner.Organization.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .organization(let value): try WorkOS.Event.ApiKeyRevoked.Data.Owner.Organization.coder.json(value)
                case .user(let value): try WorkOS.Event.ApiKeyRevoked.Data.Owner.User.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension WorkOS.Event.ApiKeyRevoked.Data.Owner {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Organization: Hashable, Sendable, JSON.Coded {
        public let type: WorkOS.Event.ApiKeyRevoked.Data.Owner.Organization.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .organization
        }

        private init(type: WorkOS.Event.ApiKeyRevoked.Data.Owner.Organization.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension WorkOS.Event.ApiKeyRevoked.Data.Owner {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public let type: WorkOS.Event.ApiKeyRevoked.Data.Owner.User.TypeValue
        public var id: String
        public var organizationId: String

        public init(id: String, organizationId: String) {
            self.id = id
            self.organizationId = organizationId
            self.type = .user
        }

        private init(type: WorkOS.Event.ApiKeyRevoked.Data.Owner.User.TypeValue, id: String, organizationId: String) {
            self.type = type
            self.id = id
            self.organizationId = organizationId
        }
    }
}

extension WorkOS.Event.ApiKeyRevoked.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiKey = "api_key"
    }
}

extension WorkOS.Event.ApiKeyRevoked.Data {
    public enum Owner: Hashable, Sendable, JSON.Coded {
        indirect case organization(WorkOS.Event.ApiKeyRevoked.Data.Owner.Organization)
        indirect case user(WorkOS.Event.ApiKeyRevoked.Data.Owner.User)
        case other(JSON)
    }
}

extension WorkOS.Event.ApiKeyRevoked {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.ApiKeyRevoked {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiKeyRevoked = "api_key.revoked"
    }
}

extension WorkOS.Event.ApiKeyRevoked {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ApiKeyRevoked.Data.Object
        public var id: String
        public var owner: WorkOS.Event.ApiKeyRevoked.Data.Owner
        public var name: String
        public var obfuscatedValue: String
        public var permissions: [String]
        public var createdAt: String
        public var updatedAt: String
        public var lastUsedAt: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            owner: WorkOS.Event.ApiKeyRevoked.Data.Owner,
            name: String,
            obfuscatedValue: String,
            permissions: [String],
            createdAt: String,
            updatedAt: String,
            lastUsedAt: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.owner = owner
            self.name = name
            self.obfuscatedValue = obfuscatedValue
            self.permissions = permissions
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.lastUsedAt = lastUsedAt
            self.expiresAt = expiresAt
            self.object = .apiKey
        }

        private init(
            object: WorkOS.Event.ApiKeyRevoked.Data.Object,
            id: String,
            owner: WorkOS.Event.ApiKeyRevoked.Data.Owner,
            name: String,
            obfuscatedValue: String,
            permissions: [String],
            createdAt: String,
            updatedAt: String,
            lastUsedAt: String?,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.object = object
            self.id = id
            self.owner = owner
            self.name = name
            self.obfuscatedValue = obfuscatedValue
            self.permissions = permissions
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.lastUsedAt = lastUsedAt
            self.expiresAt = expiresAt
        }
    }
}

extension WorkOS.Event.ApiKeyUpdated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ApiKeyUpdated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.ApiKeyUpdated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ApiKeyUpdated.Data.Owner.Organization.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.Event.ApiKeyUpdated.Data.Owner.Organization {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organization
    }
}

extension WorkOS.Event.ApiKeyUpdated.Data.Owner.User.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.Event.ApiKeyUpdated.Data.Owner.User {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case user
    }
}

extension WorkOS.Event.ApiKeyUpdated.Data.Owner {
    public static var coder: WorkOS.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("user") { return .user(try WorkOS.Event.ApiKeyUpdated.Data.Owner.User.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("organization") { return .organization(try WorkOS.Event.ApiKeyUpdated.Data.Owner.Organization.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .organization(let value): try WorkOS.Event.ApiKeyUpdated.Data.Owner.Organization.coder.json(value)
                case .user(let value): try WorkOS.Event.ApiKeyUpdated.Data.Owner.User.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

extension WorkOS.Event.ApiKeyUpdated.Data.Owner {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Organization: Hashable, Sendable, JSON.Coded {
        public let type: WorkOS.Event.ApiKeyUpdated.Data.Owner.Organization.TypeValue
        public var id: String

        public init(id: String) {
            self.id = id
            self.type = .organization
        }

        private init(type: WorkOS.Event.ApiKeyUpdated.Data.Owner.Organization.TypeValue, id: String) {
            self.type = type
            self.id = id
        }
    }
}

extension WorkOS.Event.ApiKeyUpdated.Data.Owner {
    @Coded(keys: .snake, nulls: .omitted)
    public struct User: Hashable, Sendable, JSON.Coded {
        public let type: WorkOS.Event.ApiKeyUpdated.Data.Owner.User.TypeValue
        public var id: String
        public var organizationId: String

        public init(id: String, organizationId: String) {
            self.id = id
            self.organizationId = organizationId
            self.type = .user
        }

        private init(type: WorkOS.Event.ApiKeyUpdated.Data.Owner.User.TypeValue, id: String, organizationId: String) {
            self.type = type
            self.id = id
            self.organizationId = organizationId
        }
    }
}

extension WorkOS.Event.ApiKeyUpdated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiKey = "api_key"
    }
}

extension WorkOS.Event.ApiKeyUpdated.Data {
    public enum Owner: Hashable, Sendable, JSON.Coded {
        indirect case organization(WorkOS.Event.ApiKeyUpdated.Data.Owner.Organization)
        indirect case user(WorkOS.Event.ApiKeyUpdated.Data.Owner.User)
        case other(JSON)
    }
}

extension WorkOS.Event.ApiKeyUpdated.Data {
    @Coded(keys: .snake)
    public struct PreviousAttributes: Hashable, Sendable, JSON.Coded {
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.expiresAt = expiresAt
        }
    }
}

extension WorkOS.Event.ApiKeyUpdated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.ApiKeyUpdated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case apiKeyUpdated = "api_key.updated"
    }
}

extension WorkOS.Event.ApiKeyUpdated {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ApiKeyUpdated.Data.Object
        public var id: String
        public var owner: WorkOS.Event.ApiKeyUpdated.Data.Owner
        public var name: String
        public var obfuscatedValue: String
        public var permissions: [String]
        public var createdAt: String
        public var updatedAt: String
        public var previousAttributes: WorkOS.Event.ApiKeyUpdated.Data.PreviousAttributes
        public var lastUsedAt: String?
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            owner: WorkOS.Event.ApiKeyUpdated.Data.Owner,
            name: String,
            obfuscatedValue: String,
            permissions: [String],
            createdAt: String,
            updatedAt: String,
            previousAttributes: WorkOS.Event.ApiKeyUpdated.Data.PreviousAttributes,
            lastUsedAt: String? = nil,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.owner = owner
            self.name = name
            self.obfuscatedValue = obfuscatedValue
            self.permissions = permissions
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.previousAttributes = previousAttributes
            self.lastUsedAt = lastUsedAt
            self.expiresAt = expiresAt
            self.object = .apiKey
        }

        private init(
            object: WorkOS.Event.ApiKeyUpdated.Data.Object,
            id: String,
            owner: WorkOS.Event.ApiKeyUpdated.Data.Owner,
            name: String,
            obfuscatedValue: String,
            permissions: [String],
            createdAt: String,
            updatedAt: String,
            previousAttributes: WorkOS.Event.ApiKeyUpdated.Data.PreviousAttributes,
            lastUsedAt: String?,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.object = object
            self.id = id
            self.owner = owner
            self.name = name
            self.obfuscatedValue = obfuscatedValue
            self.permissions = permissions
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.previousAttributes = previousAttributes
            self.lastUsedAt = lastUsedAt
            self.expiresAt = expiresAt
        }
    }
}

extension WorkOS.Event.ApplicationClientAccessDenied.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ApplicationClientAccessDenied.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.ApplicationClientAccessDenied {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.ApplicationClientAccessDenied {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applicationClientAccessDenied = "application.client_access_denied"
    }
}

extension WorkOS.Event.ApplicationClientAccessDenied {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var clientName: String
        public var clientKind: String
        public var point: String
        public var allowedClients: String
        public var reason: String
        public var protectedResourceId: String?
        public var knownClientFamily: String?

        public init(
            clientId: String,
            clientName: String,
            clientKind: String,
            point: String,
            allowedClients: String,
            reason: String,
            protectedResourceId: String? = nil,
            knownClientFamily: String? = nil
        ) {
            self.clientId = clientId
            self.clientName = clientName
            self.clientKind = clientKind
            self.point = point
            self.allowedClients = allowedClients
            self.reason = reason
            self.protectedResourceId = protectedResourceId
            self.knownClientFamily = knownClientFamily
        }
    }
}

extension WorkOS.Event.ApplicationGrantCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ApplicationGrantCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.ApplicationGrantCreated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ApplicationGrantCreated.Data.ApplicationActor.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "application": .application
            case "user": .user
            case "organization_membership": .organizationMembership
            case "agent": .agent
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .application: "application"
        case .user: "user"
        case .organizationMembership: "organization_membership"
        case .agent: "agent"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.ApplicationGrantCreated.Data.ApplicationActor {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case application
        case user
        case organizationMembership
        case agent
        case other(String)
    }
}

extension WorkOS.Event.ApplicationGrantCreated.Data.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "connect": .connect
            case "connect_ema": .connectEma
            case "connect_m2m": .connectM2m
            case "connect_exchange": .connectExchange
            case "agent_user": .agentUser
            case "agent_user_ema": .agentUserEma
            case "agent_anonymous": .agentAnonymous
            case "agent_autonomous": .agentAutonomous
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .connect: "connect"
        case .connectEma: "connect_ema"
        case .connectM2m: "connect_m2m"
        case .connectExchange: "connect_exchange"
        case .agentUser: "agent_user"
        case .agentUserEma: "agent_user_ema"
        case .agentAnonymous: "agent_anonymous"
        case .agentAutonomous: "agent_autonomous"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.ApplicationGrantCreated.Data.ApplicationAuthorization.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authorization_code": .authorizationCode
            case "device_code": .deviceCode
            case "legacy_refresh_token": .legacyRefreshToken
            case "idp_connection": .idpConnection
            case "issuer_trust": .issuerTrust
            case "client_credential": .clientCredential
            case "token_exchange": .tokenExchange
            case "session": .session
            case "workos_api_key": .workosApiKey
            case "agent_registration": .agentRegistration
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authorizationCode: "authorization_code"
        case .deviceCode: "device_code"
        case .legacyRefreshToken: "legacy_refresh_token"
        case .idpConnection: "idp_connection"
        case .issuerTrust: "issuer_trust"
        case .clientCredential: "client_credential"
        case .tokenExchange: "token_exchange"
        case .session: "session"
        case .workosApiKey: "workos_api_key"
        case .agentRegistration: "agent_registration"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.ApplicationGrantCreated.Data.ApplicationAuthorization {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authorizationCode
        case deviceCode
        case legacyRefreshToken
        case idpConnection
        case issuerTrust
        case clientCredential
        case tokenExchange
        case session
        case workosApiKey
        case agentRegistration
        case other(String)
    }
}

extension WorkOS.Event.ApplicationGrantCreated.Data.AuthkitOauthResource.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "registered": .registered
            case "environment": .environment
            case "application": .application
            case "unregistered": .unregistered
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .registered: "registered"
        case .environment: "environment"
        case .application: "application"
        case .unregistered: "unregistered"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.ApplicationGrantCreated.Data.AuthkitOauthResource {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case registered
        case environment
        case application
        case unregistered
        case other(String)
    }
}

extension WorkOS.Event.ApplicationGrantCreated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applicationGrant = "application_grant"
    }
}

extension WorkOS.Event.ApplicationGrantCreated.Data {
    @Coded(keys: .snake)
    public struct ApplicationActor: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var kind: WorkOS.Event.ApplicationGrantCreated.Data.ApplicationActor.Kind
        public var userId: String?
        public var organizationMembershipId: String?
        public var agentInstanceId: String?

        public init(id: String, kind: WorkOS.Event.ApplicationGrantCreated.Data.ApplicationActor.Kind, userId: String? = nil, organizationMembershipId: String? = nil, agentInstanceId: String? = nil) {
            self.id = id
            self.kind = kind
            self.userId = userId
            self.organizationMembershipId = organizationMembershipId
            self.agentInstanceId = agentInstanceId
        }
    }
}

extension WorkOS.Event.ApplicationGrantCreated.Data {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case connect
        case connectEma
        case connectM2m
        case connectExchange
        case agentUser
        case agentUserEma
        case agentAnonymous
        case agentAutonomous
        case other(String)
    }
}

extension WorkOS.Event.ApplicationGrantCreated.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationAuthorization: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var kind: WorkOS.Event.ApplicationGrantCreated.Data.ApplicationAuthorization.Kind
        public var authkitAuthorizationCodeId: String?
        public var deviceAuthorizationId: String?
        public var sessionRefreshTokenId: String?
        public var connectionId: String?
        public var issuerTrustId: String?
        public var applicationCredentialId: String?
        public var parentApplicationGrantId: String?
        public var sessionId: String?
        public var workosApiKeyId: String?
        public var agentRegistrationId: String?

        public init(
            id: String,
            kind: WorkOS.Event.ApplicationGrantCreated.Data.ApplicationAuthorization.Kind,
            authkitAuthorizationCodeId: String? = nil,
            deviceAuthorizationId: String? = nil,
            sessionRefreshTokenId: String? = nil,
            connectionId: String? = nil,
            issuerTrustId: String? = nil,
            applicationCredentialId: String? = nil,
            parentApplicationGrantId: String? = nil,
            sessionId: String? = nil,
            workosApiKeyId: String? = nil,
            agentRegistrationId: String? = nil
        ) {
            self.id = id
            self.kind = kind
            self.authkitAuthorizationCodeId = authkitAuthorizationCodeId
            self.deviceAuthorizationId = deviceAuthorizationId
            self.sessionRefreshTokenId = sessionRefreshTokenId
            self.connectionId = connectionId
            self.issuerTrustId = issuerTrustId
            self.applicationCredentialId = applicationCredentialId
            self.parentApplicationGrantId = parentApplicationGrantId
            self.sessionId = sessionId
            self.workosApiKeyId = workosApiKeyId
            self.agentRegistrationId = agentRegistrationId
        }
    }
}

extension WorkOS.Event.ApplicationGrantCreated.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthkitOauthResource: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var kind: WorkOS.Event.ApplicationGrantCreated.Data.AuthkitOauthResource.Kind
        public var uri: String

        public init(id: String, kind: WorkOS.Event.ApplicationGrantCreated.Data.AuthkitOauthResource.Kind, uri: String) {
            self.id = id
            self.kind = kind
            self.uri = uri
        }
    }
}

extension WorkOS.Event.ApplicationGrantCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.ApplicationGrantCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applicationGrantCreated = "application.grant.created"
    }
}

extension WorkOS.Event.ApplicationGrantCreated {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ApplicationGrantCreated.Data.Object
        public var id: String
        public var applicationId: String
        public var applicationActor: WorkOS.Event.ApplicationGrantCreated.Data.ApplicationActor
        public var kind: WorkOS.Event.ApplicationGrantCreated.Data.Kind
        public var applicationAuthorization: WorkOS.Event.ApplicationGrantCreated.Data.ApplicationAuthorization
        public var authkitOauthResource: WorkOS.Event.ApplicationGrantCreated.Data.AuthkitOauthResource
        public var scopes: [String]
        public var createdAt: String
        public var updatedAt: String
        public var organizationId: String?
        public var applicationConsentId: String?
        public var revokedAt: String?

        public init(
            id: String,
            applicationId: String,
            applicationActor: WorkOS.Event.ApplicationGrantCreated.Data.ApplicationActor,
            kind: WorkOS.Event.ApplicationGrantCreated.Data.Kind,
            applicationAuthorization: WorkOS.Event.ApplicationGrantCreated.Data.ApplicationAuthorization,
            authkitOauthResource: WorkOS.Event.ApplicationGrantCreated.Data.AuthkitOauthResource,
            scopes: [String],
            createdAt: String,
            updatedAt: String,
            organizationId: String? = nil,
            applicationConsentId: String? = nil,
            revokedAt: String? = nil
        ) {
            self.id = id
            self.applicationId = applicationId
            self.applicationActor = applicationActor
            self.kind = kind
            self.applicationAuthorization = applicationAuthorization
            self.authkitOauthResource = authkitOauthResource
            self.scopes = scopes
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.organizationId = organizationId
            self.applicationConsentId = applicationConsentId
            self.revokedAt = revokedAt
            self.object = .applicationGrant
        }

        private init(
            object: WorkOS.Event.ApplicationGrantCreated.Data.Object,
            id: String,
            applicationId: String,
            applicationActor: WorkOS.Event.ApplicationGrantCreated.Data.ApplicationActor,
            kind: WorkOS.Event.ApplicationGrantCreated.Data.Kind,
            applicationAuthorization: WorkOS.Event.ApplicationGrantCreated.Data.ApplicationAuthorization,
            authkitOauthResource: WorkOS.Event.ApplicationGrantCreated.Data.AuthkitOauthResource,
            scopes: [String],
            createdAt: String,
            updatedAt: String,
            organizationId: String?,
            applicationConsentId: String?,
            revokedAt: String?
        ) {
            self.object = object
            self.id = id
            self.applicationId = applicationId
            self.applicationActor = applicationActor
            self.kind = kind
            self.applicationAuthorization = applicationAuthorization
            self.authkitOauthResource = authkitOauthResource
            self.scopes = scopes
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.organizationId = organizationId
            self.applicationConsentId = applicationConsentId
            self.revokedAt = revokedAt
        }
    }
}

extension WorkOS.Event.ApplicationGrantDownscoped.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ApplicationGrantDownscoped.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.ApplicationGrantDownscoped.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ApplicationGrantDownscoped.Data.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "connect": .connect
            case "connect_ema": .connectEma
            case "connect_m2m": .connectM2m
            case "connect_exchange": .connectExchange
            case "agent_user": .agentUser
            case "agent_user_ema": .agentUserEma
            case "agent_anonymous": .agentAnonymous
            case "agent_autonomous": .agentAutonomous
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .connect: "connect"
        case .connectEma: "connect_ema"
        case .connectM2m: "connect_m2m"
        case .connectExchange: "connect_exchange"
        case .agentUser: "agent_user"
        case .agentUserEma: "agent_user_ema"
        case .agentAnonymous: "agent_anonymous"
        case .agentAutonomous: "agent_autonomous"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.ApplicationGrantDownscoped.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applicationGrant = "application_grant"
    }
}

extension WorkOS.Event.ApplicationGrantDownscoped.Data {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case connect
        case connectEma
        case connectM2m
        case connectExchange
        case agentUser
        case agentUserEma
        case agentAnonymous
        case agentAutonomous
        case other(String)
    }
}

extension WorkOS.Event.ApplicationGrantDownscoped {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.ApplicationGrantDownscoped {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applicationGrantDownscoped = "application.grant.downscoped"
    }
}

extension WorkOS.Event.ApplicationGrantDownscoped {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ApplicationGrantDownscoped.Data.Object
        public var id: String
        public var kind: WorkOS.Event.ApplicationGrantDownscoped.Data.Kind
        public var applicationId: String
        public var applicationActorId: String
        public var applicationAuthorizationId: String
        public var authkitOauthResourceId: String
        public var removedScopes: [String]
        public var organizationId: String?
        public var applicationConsentId: String?

        public init(
            id: String,
            kind: WorkOS.Event.ApplicationGrantDownscoped.Data.Kind,
            applicationId: String,
            applicationActorId: String,
            applicationAuthorizationId: String,
            authkitOauthResourceId: String,
            removedScopes: [String],
            organizationId: String? = nil,
            applicationConsentId: String? = nil
        ) {
            self.id = id
            self.kind = kind
            self.applicationId = applicationId
            self.applicationActorId = applicationActorId
            self.applicationAuthorizationId = applicationAuthorizationId
            self.authkitOauthResourceId = authkitOauthResourceId
            self.removedScopes = removedScopes
            self.organizationId = organizationId
            self.applicationConsentId = applicationConsentId
            self.object = .applicationGrant
        }

        private init(
            object: WorkOS.Event.ApplicationGrantDownscoped.Data.Object,
            id: String,
            kind: WorkOS.Event.ApplicationGrantDownscoped.Data.Kind,
            applicationId: String,
            applicationActorId: String,
            applicationAuthorizationId: String,
            authkitOauthResourceId: String,
            removedScopes: [String],
            organizationId: String?,
            applicationConsentId: String?
        ) {
            self.object = object
            self.id = id
            self.kind = kind
            self.applicationId = applicationId
            self.applicationActorId = applicationActorId
            self.applicationAuthorizationId = applicationAuthorizationId
            self.authkitOauthResourceId = authkitOauthResourceId
            self.removedScopes = removedScopes
            self.organizationId = organizationId
            self.applicationConsentId = applicationConsentId
        }
    }
}

extension WorkOS.Event.ApplicationGrantRevoked.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ApplicationGrantRevoked.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.ApplicationGrantRevoked.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ApplicationGrantRevoked.Data.Kind {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "connect": .connect
            case "connect_ema": .connectEma
            case "connect_m2m": .connectM2m
            case "connect_exchange": .connectExchange
            case "agent_user": .agentUser
            case "agent_user_ema": .agentUserEma
            case "agent_anonymous": .agentAnonymous
            case "agent_autonomous": .agentAutonomous
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .connect: "connect"
        case .connectEma: "connect_ema"
        case .connectM2m: "connect_m2m"
        case .connectExchange: "connect_exchange"
        case .agentUser: "agent_user"
        case .agentUserEma: "agent_user_ema"
        case .agentAnonymous: "agent_anonymous"
        case .agentAutonomous: "agent_autonomous"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.ApplicationGrantRevoked.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applicationGrant = "application_grant"
    }
}

extension WorkOS.Event.ApplicationGrantRevoked.Data {
    public enum Kind: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case connect
        case connectEma
        case connectM2m
        case connectExchange
        case agentUser
        case agentUserEma
        case agentAnonymous
        case agentAutonomous
        case other(String)
    }
}

extension WorkOS.Event.ApplicationGrantRevoked {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.ApplicationGrantRevoked {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applicationGrantRevoked = "application.grant.revoked"
    }
}

extension WorkOS.Event.ApplicationGrantRevoked {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ApplicationGrantRevoked.Data.Object
        public var id: String
        public var kind: WorkOS.Event.ApplicationGrantRevoked.Data.Kind
        public var applicationId: String
        public var applicationActorId: String
        public var applicationAuthorizationId: String
        public var authkitOauthResourceId: String
        public var organizationId: String?
        public var applicationConsentId: String?
        public var revokedAt: String?

        public init(
            id: String,
            kind: WorkOS.Event.ApplicationGrantRevoked.Data.Kind,
            applicationId: String,
            applicationActorId: String,
            applicationAuthorizationId: String,
            authkitOauthResourceId: String,
            organizationId: String? = nil,
            applicationConsentId: String? = nil,
            revokedAt: String? = nil
        ) {
            self.id = id
            self.kind = kind
            self.applicationId = applicationId
            self.applicationActorId = applicationActorId
            self.applicationAuthorizationId = applicationAuthorizationId
            self.authkitOauthResourceId = authkitOauthResourceId
            self.organizationId = organizationId
            self.applicationConsentId = applicationConsentId
            self.revokedAt = revokedAt
            self.object = .applicationGrant
        }

        private init(
            object: WorkOS.Event.ApplicationGrantRevoked.Data.Object,
            id: String,
            kind: WorkOS.Event.ApplicationGrantRevoked.Data.Kind,
            applicationId: String,
            applicationActorId: String,
            applicationAuthorizationId: String,
            authkitOauthResourceId: String,
            organizationId: String?,
            applicationConsentId: String?,
            revokedAt: String?
        ) {
            self.object = object
            self.id = id
            self.kind = kind
            self.applicationId = applicationId
            self.applicationActorId = applicationActorId
            self.applicationAuthorizationId = applicationAuthorizationId
            self.authkitOauthResourceId = authkitOauthResourceId
            self.organizationId = organizationId
            self.applicationConsentId = applicationConsentId
            self.revokedAt = revokedAt
        }
    }
}

extension WorkOS.Event.ApplicationTokenExchangeFailed.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ApplicationTokenExchangeFailed.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.ApplicationTokenExchangeFailed.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String

        public init(code: String, message: String) {
            self.code = code
            self.message = message
        }
    }
}

extension WorkOS.Event.ApplicationTokenExchangeFailed {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.ApplicationTokenExchangeFailed {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applicationTokenExchangeFailed = "application.token_exchange_failed"
    }
}

extension WorkOS.Event.ApplicationTokenExchangeFailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var grantType: String
        public var clientId: String
        public var error: WorkOS.Event.ApplicationTokenExchangeFailed.Data.Error
        public var issuer: String?
        public var unverifiedEmail: String?
        public var unverifiedEmailDomain: String?
        public var signatureVerified: Bool?

        public init(
            grantType: String,
            clientId: String,
            error: WorkOS.Event.ApplicationTokenExchangeFailed.Data.Error,
            issuer: String? = nil,
            unverifiedEmail: String? = nil,
            unverifiedEmailDomain: String? = nil,
            signatureVerified: Bool? = nil
        ) {
            self.grantType = grantType
            self.clientId = clientId
            self.error = error
            self.issuer = issuer
            self.unverifiedEmail = unverifiedEmail
            self.unverifiedEmailDomain = unverifiedEmailDomain
            self.signatureVerified = signatureVerified
        }
    }
}

extension WorkOS.Event.ApplicationTokenExchangeSucceeded.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ApplicationTokenExchangeSucceeded.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.ApplicationTokenExchangeSucceeded {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.ApplicationTokenExchangeSucceeded {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case applicationTokenExchangeSucceeded = "application.token_exchange_succeeded"
    }
}

extension WorkOS.Event.ApplicationTokenExchangeSucceeded {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var grantType: String
        public var clientId: String
        public var userId: String
        public var email: String
        public var issuer: String
        public var jti: String
        public var organizationId: String?
        public var connectionId: String?

        public init(grantType: String, clientId: String, userId: String, email: String, issuer: String, jti: String, organizationId: String? = nil, connectionId: String? = nil) {
            self.grantType = grantType
            self.clientId = clientId
            self.userId = userId
            self.email = email
            self.issuer = issuer
            self.jti = jti
            self.organizationId = organizationId
            self.connectionId = connectionId
        }
    }
}

extension WorkOS.Event.AuthenticationEmailVerificationFailed.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationEmailVerificationFailed.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationEmailVerificationFailed.Data.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationEmailVerificationFailed.Data.Status {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationEmailVerificationFailed.Data {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emailVerification = "email_verification"
    }
}

extension WorkOS.Event.AuthenticationEmailVerificationFailed.Data {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failed
    }
}

extension WorkOS.Event.AuthenticationEmailVerificationFailed.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String
        public var radarDetectionId: String?

        public init(code: String, message: String, radarDetectionId: String? = nil) {
            self.code = code
            self.message = message
            self.radarDetectionId = radarDetectionId
        }
    }
}

extension WorkOS.Event.AuthenticationEmailVerificationFailed {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AuthenticationEmailVerificationFailed {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authenticationEmailVerificationFailed = "authentication.email_verification_failed"
    }
}

extension WorkOS.Event.AuthenticationEmailVerificationFailed {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let type: WorkOS.Event.AuthenticationEmailVerificationFailed.Data.TypeValue
        public let status: WorkOS.Event.AuthenticationEmailVerificationFailed.Data.Status
        public var error: WorkOS.Event.AuthenticationEmailVerificationFailed.Data.Error
        public var ipAddress: String?
        public var userAgent: String?
        public var userId: String?
        public var email: String?

        public init(error: WorkOS.Event.AuthenticationEmailVerificationFailed.Data.Error, ipAddress: String? = nil, userAgent: String? = nil, userId: String? = nil, email: String? = nil) {
            self.error = error
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.userId = userId
            self.email = email
            self.type = .emailVerification
            self.status = .failed
        }

        private init(
            type: WorkOS.Event.AuthenticationEmailVerificationFailed.Data.TypeValue,
            status: WorkOS.Event.AuthenticationEmailVerificationFailed.Data.Status,
            error: WorkOS.Event.AuthenticationEmailVerificationFailed.Data.Error,
            ipAddress: String?,
            userAgent: String?,
            userId: String?,
            email: String?
        ) {
            self.type = type
            self.status = status
            self.error = error
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.userId = userId
            self.email = email
        }
    }
}

extension WorkOS.Event.AuthenticationEmailVerificationSucceeded.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationEmailVerificationSucceeded.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationEmailVerificationSucceeded.Data.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationEmailVerificationSucceeded.Data.Status {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationEmailVerificationSucceeded.Data {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emailVerification = "email_verification"
    }
}

extension WorkOS.Event.AuthenticationEmailVerificationSucceeded.Data {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case succeeded
    }
}

extension WorkOS.Event.AuthenticationEmailVerificationSucceeded {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AuthenticationEmailVerificationSucceeded {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authenticationEmailVerificationSucceeded = "authentication.email_verification_succeeded"
    }
}

extension WorkOS.Event.AuthenticationEmailVerificationSucceeded {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let type: WorkOS.Event.AuthenticationEmailVerificationSucceeded.Data.TypeValue
        public let status: WorkOS.Event.AuthenticationEmailVerificationSucceeded.Data.Status
        public var userId: String
        public var email: String
        public var ipAddress: String?
        public var userAgent: String?

        public init(userId: String, email: String, ipAddress: String? = nil, userAgent: String? = nil) {
            self.userId = userId
            self.email = email
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.type = .emailVerification
            self.status = .succeeded
        }

        private init(
            type: WorkOS.Event.AuthenticationEmailVerificationSucceeded.Data.TypeValue,
            status: WorkOS.Event.AuthenticationEmailVerificationSucceeded.Data.Status,
            userId: String,
            email: String,
            ipAddress: String?,
            userAgent: String?
        ) {
            self.type = type
            self.status = status
            self.userId = userId
            self.email = email
            self.ipAddress = ipAddress
            self.userAgent = userAgent
        }
    }
}

extension WorkOS.Event.AuthenticationFactorCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationFactorCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationFactorCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AuthenticationFactorCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authenticationFactorCreated = "authentication_factor.created"
    }
}

extension WorkOS.Event.AuthenticationFactorDeleted.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationFactorDeleted.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationFactorDeleted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AuthenticationFactorDeleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authenticationFactorDeleted = "authentication_factor.deleted"
    }
}

extension WorkOS.Event.AuthenticationFactorVerified.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationFactorVerified.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationFactorVerified {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AuthenticationFactorVerified {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authenticationFactorVerified = "authentication_factor.verified"
    }
}

extension WorkOS.Event.AuthenticationMagicAuthFailed.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationMagicAuthFailed.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationMagicAuthFailed.Data.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationMagicAuthFailed.Data.Status {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationMagicAuthFailed.Data {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case magicAuth = "magic_auth"
    }
}

extension WorkOS.Event.AuthenticationMagicAuthFailed.Data {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failed
    }
}

extension WorkOS.Event.AuthenticationMagicAuthFailed.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String
        public var radarDetectionId: String?

        public init(code: String, message: String, radarDetectionId: String? = nil) {
            self.code = code
            self.message = message
            self.radarDetectionId = radarDetectionId
        }
    }
}

extension WorkOS.Event.AuthenticationMagicAuthFailed {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AuthenticationMagicAuthFailed {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authenticationMagicAuthFailed = "authentication.magic_auth_failed"
    }
}

extension WorkOS.Event.AuthenticationMagicAuthFailed {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let type: WorkOS.Event.AuthenticationMagicAuthFailed.Data.TypeValue
        public let status: WorkOS.Event.AuthenticationMagicAuthFailed.Data.Status
        public var error: WorkOS.Event.AuthenticationMagicAuthFailed.Data.Error
        public var ipAddress: String?
        public var userAgent: String?
        public var userId: String?
        public var email: String?

        public init(error: WorkOS.Event.AuthenticationMagicAuthFailed.Data.Error, ipAddress: String? = nil, userAgent: String? = nil, userId: String? = nil, email: String? = nil) {
            self.error = error
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.userId = userId
            self.email = email
            self.type = .magicAuth
            self.status = .failed
        }

        private init(
            type: WorkOS.Event.AuthenticationMagicAuthFailed.Data.TypeValue,
            status: WorkOS.Event.AuthenticationMagicAuthFailed.Data.Status,
            error: WorkOS.Event.AuthenticationMagicAuthFailed.Data.Error,
            ipAddress: String?,
            userAgent: String?,
            userId: String?,
            email: String?
        ) {
            self.type = type
            self.status = status
            self.error = error
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.userId = userId
            self.email = email
        }
    }
}

extension WorkOS.Event.AuthenticationMagicAuthSucceeded.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationMagicAuthSucceeded.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationMagicAuthSucceeded.Data.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationMagicAuthSucceeded.Data.Status {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationMagicAuthSucceeded.Data {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case magicAuth = "magic_auth"
    }
}

extension WorkOS.Event.AuthenticationMagicAuthSucceeded.Data {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case succeeded
    }
}

extension WorkOS.Event.AuthenticationMagicAuthSucceeded {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AuthenticationMagicAuthSucceeded {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authenticationMagicAuthSucceeded = "authentication.magic_auth_succeeded"
    }
}

extension WorkOS.Event.AuthenticationMagicAuthSucceeded {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let type: WorkOS.Event.AuthenticationMagicAuthSucceeded.Data.TypeValue
        public let status: WorkOS.Event.AuthenticationMagicAuthSucceeded.Data.Status
        public var userId: String
        public var email: String
        public var ipAddress: String?
        public var userAgent: String?

        public init(userId: String, email: String, ipAddress: String? = nil, userAgent: String? = nil) {
            self.userId = userId
            self.email = email
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.type = .magicAuth
            self.status = .succeeded
        }

        private init(
            type: WorkOS.Event.AuthenticationMagicAuthSucceeded.Data.TypeValue,
            status: WorkOS.Event.AuthenticationMagicAuthSucceeded.Data.Status,
            userId: String,
            email: String,
            ipAddress: String?,
            userAgent: String?
        ) {
            self.type = type
            self.status = status
            self.userId = userId
            self.email = email
            self.ipAddress = ipAddress
            self.userAgent = userAgent
        }
    }
}

extension WorkOS.Event.AuthenticationMfaFailed.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationMfaFailed.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationMfaFailed.Data.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationMfaFailed.Data.Status {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationMfaFailed.Data {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mfa
    }
}

extension WorkOS.Event.AuthenticationMfaFailed.Data {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failed
    }
}

extension WorkOS.Event.AuthenticationMfaFailed.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String
        public var radarDetectionId: String?

        public init(code: String, message: String, radarDetectionId: String? = nil) {
            self.code = code
            self.message = message
            self.radarDetectionId = radarDetectionId
        }
    }
}

extension WorkOS.Event.AuthenticationMfaFailed {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AuthenticationMfaFailed {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authenticationMfaFailed = "authentication.mfa_failed"
    }
}

extension WorkOS.Event.AuthenticationMfaFailed {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let type: WorkOS.Event.AuthenticationMfaFailed.Data.TypeValue
        public let status: WorkOS.Event.AuthenticationMfaFailed.Data.Status
        public var error: WorkOS.Event.AuthenticationMfaFailed.Data.Error
        public var ipAddress: String?
        public var userAgent: String?
        public var userId: String?
        public var email: String?

        public init(error: WorkOS.Event.AuthenticationMfaFailed.Data.Error, ipAddress: String? = nil, userAgent: String? = nil, userId: String? = nil, email: String? = nil) {
            self.error = error
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.userId = userId
            self.email = email
            self.type = .mfa
            self.status = .failed
        }

        private init(
            type: WorkOS.Event.AuthenticationMfaFailed.Data.TypeValue,
            status: WorkOS.Event.AuthenticationMfaFailed.Data.Status,
            error: WorkOS.Event.AuthenticationMfaFailed.Data.Error,
            ipAddress: String?,
            userAgent: String?,
            userId: String?,
            email: String?
        ) {
            self.type = type
            self.status = status
            self.error = error
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.userId = userId
            self.email = email
        }
    }
}

extension WorkOS.Event.AuthenticationMfaSucceeded.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationMfaSucceeded.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationMfaSucceeded.Data.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationMfaSucceeded.Data.Status {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationMfaSucceeded.Data {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case mfa
    }
}

extension WorkOS.Event.AuthenticationMfaSucceeded.Data {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case succeeded
    }
}

extension WorkOS.Event.AuthenticationMfaSucceeded {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AuthenticationMfaSucceeded {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authenticationMfaSucceeded = "authentication.mfa_succeeded"
    }
}

extension WorkOS.Event.AuthenticationMfaSucceeded {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let type: WorkOS.Event.AuthenticationMfaSucceeded.Data.TypeValue
        public let status: WorkOS.Event.AuthenticationMfaSucceeded.Data.Status
        public var userId: String
        public var email: String
        public var ipAddress: String?
        public var userAgent: String?

        public init(userId: String, email: String, ipAddress: String? = nil, userAgent: String? = nil) {
            self.userId = userId
            self.email = email
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.type = .mfa
            self.status = .succeeded
        }

        private init(
            type: WorkOS.Event.AuthenticationMfaSucceeded.Data.TypeValue,
            status: WorkOS.Event.AuthenticationMfaSucceeded.Data.Status,
            userId: String,
            email: String,
            ipAddress: String?,
            userAgent: String?
        ) {
            self.type = type
            self.status = status
            self.userId = userId
            self.email = email
            self.ipAddress = ipAddress
            self.userAgent = userAgent
        }
    }
}

extension WorkOS.Event.AuthenticationOauthFailed.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationOauthFailed.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationOauthFailed.Data.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationOauthFailed.Data.Status {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationOauthFailed.Data {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oauth
    }
}

extension WorkOS.Event.AuthenticationOauthFailed.Data {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failed
    }
}

extension WorkOS.Event.AuthenticationOauthFailed.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String
        public var radarDetectionId: String?

        public init(code: String, message: String, radarDetectionId: String? = nil) {
            self.code = code
            self.message = message
            self.radarDetectionId = radarDetectionId
        }
    }
}

extension WorkOS.Event.AuthenticationOauthFailed {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AuthenticationOauthFailed {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authenticationOauthFailed = "authentication.oauth_failed"
    }
}

extension WorkOS.Event.AuthenticationOauthFailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let type: WorkOS.Event.AuthenticationOauthFailed.Data.TypeValue
        public let status: WorkOS.Event.AuthenticationOauthFailed.Data.Status
        public var error: WorkOS.Event.AuthenticationOauthFailed.Data.Error
        public var ipAddress: String?
        public var userAgent: String?
        public var userId: String?
        public var email: String?
        public var provider: String?

        public init(
            error: WorkOS.Event.AuthenticationOauthFailed.Data.Error,
            ipAddress: String? = nil,
            userAgent: String? = nil,
            userId: String? = nil,
            email: String? = nil,
            provider: String? = nil
        ) {
            self.error = error
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.userId = userId
            self.email = email
            self.provider = provider
            self.type = .oauth
            self.status = .failed
        }

        private init(
            type: WorkOS.Event.AuthenticationOauthFailed.Data.TypeValue,
            status: WorkOS.Event.AuthenticationOauthFailed.Data.Status,
            error: WorkOS.Event.AuthenticationOauthFailed.Data.Error,
            ipAddress: String?,
            userAgent: String?,
            userId: String?,
            email: String?,
            provider: String?
        ) {
            self.type = type
            self.status = status
            self.error = error
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.userId = userId
            self.email = email
            self.provider = provider
        }
    }
}

extension WorkOS.Event.AuthenticationOauthSucceeded.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationOauthSucceeded.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationOauthSucceeded.Data.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationOauthSucceeded.Data.Status {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationOauthSucceeded.Data {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case oauth
    }
}

extension WorkOS.Event.AuthenticationOauthSucceeded.Data {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case succeeded
    }
}

extension WorkOS.Event.AuthenticationOauthSucceeded {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AuthenticationOauthSucceeded {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authenticationOauthSucceeded = "authentication.oauth_succeeded"
    }
}

extension WorkOS.Event.AuthenticationOauthSucceeded {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let type: WorkOS.Event.AuthenticationOauthSucceeded.Data.TypeValue
        public let status: WorkOS.Event.AuthenticationOauthSucceeded.Data.Status
        public var email: String
        public var ipAddress: String?
        public var userAgent: String?
        public var userId: String?
        public var provider: String?

        public init(email: String, ipAddress: String? = nil, userAgent: String? = nil, userId: String? = nil, provider: String? = nil) {
            self.email = email
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.userId = userId
            self.provider = provider
            self.type = .oauth
            self.status = .succeeded
        }

        private init(
            type: WorkOS.Event.AuthenticationOauthSucceeded.Data.TypeValue,
            status: WorkOS.Event.AuthenticationOauthSucceeded.Data.Status,
            email: String,
            ipAddress: String?,
            userAgent: String?,
            userId: String?,
            provider: String?
        ) {
            self.type = type
            self.status = status
            self.email = email
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.userId = userId
            self.provider = provider
        }
    }
}

extension WorkOS.Event.AuthenticationPasskeyFailed.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationPasskeyFailed.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationPasskeyFailed.Data.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationPasskeyFailed.Data.Status {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationPasskeyFailed.Data {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case passkey
    }
}

extension WorkOS.Event.AuthenticationPasskeyFailed.Data {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failed
    }
}

extension WorkOS.Event.AuthenticationPasskeyFailed.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String
        public var radarDetectionId: String?

        public init(code: String, message: String, radarDetectionId: String? = nil) {
            self.code = code
            self.message = message
            self.radarDetectionId = radarDetectionId
        }
    }
}

extension WorkOS.Event.AuthenticationPasskeyFailed {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AuthenticationPasskeyFailed {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authenticationPasskeyFailed = "authentication.passkey_failed"
    }
}

extension WorkOS.Event.AuthenticationPasskeyFailed {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let type: WorkOS.Event.AuthenticationPasskeyFailed.Data.TypeValue
        public let status: WorkOS.Event.AuthenticationPasskeyFailed.Data.Status
        public var error: WorkOS.Event.AuthenticationPasskeyFailed.Data.Error
        public var ipAddress: String?
        public var userAgent: String?
        public var userId: String?
        public var email: String?

        public init(error: WorkOS.Event.AuthenticationPasskeyFailed.Data.Error, ipAddress: String? = nil, userAgent: String? = nil, userId: String? = nil, email: String? = nil) {
            self.error = error
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.userId = userId
            self.email = email
            self.type = .passkey
            self.status = .failed
        }

        private init(
            type: WorkOS.Event.AuthenticationPasskeyFailed.Data.TypeValue,
            status: WorkOS.Event.AuthenticationPasskeyFailed.Data.Status,
            error: WorkOS.Event.AuthenticationPasskeyFailed.Data.Error,
            ipAddress: String?,
            userAgent: String?,
            userId: String?,
            email: String?
        ) {
            self.type = type
            self.status = status
            self.error = error
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.userId = userId
            self.email = email
        }
    }
}

extension WorkOS.Event.AuthenticationPasskeySucceeded.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationPasskeySucceeded.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationPasskeySucceeded.Data.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationPasskeySucceeded.Data.Status {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationPasskeySucceeded.Data {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case passkey
    }
}

extension WorkOS.Event.AuthenticationPasskeySucceeded.Data {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case succeeded
    }
}

extension WorkOS.Event.AuthenticationPasskeySucceeded {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AuthenticationPasskeySucceeded {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authenticationPasskeySucceeded = "authentication.passkey_succeeded"
    }
}

extension WorkOS.Event.AuthenticationPasskeySucceeded {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let type: WorkOS.Event.AuthenticationPasskeySucceeded.Data.TypeValue
        public let status: WorkOS.Event.AuthenticationPasskeySucceeded.Data.Status
        public var userId: String
        public var email: String
        public var ipAddress: String?
        public var userAgent: String?

        public init(userId: String, email: String, ipAddress: String? = nil, userAgent: String? = nil) {
            self.userId = userId
            self.email = email
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.type = .passkey
            self.status = .succeeded
        }

        private init(
            type: WorkOS.Event.AuthenticationPasskeySucceeded.Data.TypeValue,
            status: WorkOS.Event.AuthenticationPasskeySucceeded.Data.Status,
            userId: String,
            email: String,
            ipAddress: String?,
            userAgent: String?
        ) {
            self.type = type
            self.status = status
            self.userId = userId
            self.email = email
            self.ipAddress = ipAddress
            self.userAgent = userAgent
        }
    }
}

extension WorkOS.Event.AuthenticationPasswordFailed.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationPasswordFailed.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationPasswordFailed.Data.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationPasswordFailed.Data.Status {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationPasswordFailed.Data {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case password
    }
}

extension WorkOS.Event.AuthenticationPasswordFailed.Data {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failed
    }
}

extension WorkOS.Event.AuthenticationPasswordFailed.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String
        public var radarDetectionId: String?

        public init(code: String, message: String, radarDetectionId: String? = nil) {
            self.code = code
            self.message = message
            self.radarDetectionId = radarDetectionId
        }
    }
}

extension WorkOS.Event.AuthenticationPasswordFailed {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AuthenticationPasswordFailed {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authenticationPasswordFailed = "authentication.password_failed"
    }
}

extension WorkOS.Event.AuthenticationPasswordFailed {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let type: WorkOS.Event.AuthenticationPasswordFailed.Data.TypeValue
        public let status: WorkOS.Event.AuthenticationPasswordFailed.Data.Status
        public var error: WorkOS.Event.AuthenticationPasswordFailed.Data.Error
        public var ipAddress: String?
        public var userAgent: String?
        public var userId: String?
        public var email: String?

        public init(error: WorkOS.Event.AuthenticationPasswordFailed.Data.Error, ipAddress: String? = nil, userAgent: String? = nil, userId: String? = nil, email: String? = nil) {
            self.error = error
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.userId = userId
            self.email = email
            self.type = .password
            self.status = .failed
        }

        private init(
            type: WorkOS.Event.AuthenticationPasswordFailed.Data.TypeValue,
            status: WorkOS.Event.AuthenticationPasswordFailed.Data.Status,
            error: WorkOS.Event.AuthenticationPasswordFailed.Data.Error,
            ipAddress: String?,
            userAgent: String?,
            userId: String?,
            email: String?
        ) {
            self.type = type
            self.status = status
            self.error = error
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.userId = userId
            self.email = email
        }
    }
}

extension WorkOS.Event.AuthenticationPasswordSucceeded.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationPasswordSucceeded.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationPasswordSucceeded.Data.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationPasswordSucceeded.Data.Status {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationPasswordSucceeded.Data {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case password
    }
}

extension WorkOS.Event.AuthenticationPasswordSucceeded.Data {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case succeeded
    }
}

extension WorkOS.Event.AuthenticationPasswordSucceeded {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AuthenticationPasswordSucceeded {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authenticationPasswordSucceeded = "authentication.password_succeeded"
    }
}

extension WorkOS.Event.AuthenticationPasswordSucceeded {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let type: WorkOS.Event.AuthenticationPasswordSucceeded.Data.TypeValue
        public let status: WorkOS.Event.AuthenticationPasswordSucceeded.Data.Status
        public var userId: String
        public var email: String
        public var ipAddress: String?
        public var userAgent: String?

        public init(userId: String, email: String, ipAddress: String? = nil, userAgent: String? = nil) {
            self.userId = userId
            self.email = email
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.type = .password
            self.status = .succeeded
        }

        private init(
            type: WorkOS.Event.AuthenticationPasswordSucceeded.Data.TypeValue,
            status: WorkOS.Event.AuthenticationPasswordSucceeded.Data.Status,
            userId: String,
            email: String,
            ipAddress: String?,
            userAgent: String?
        ) {
            self.type = type
            self.status = status
            self.userId = userId
            self.email = email
            self.ipAddress = ipAddress
            self.userAgent = userAgent
        }
    }
}

extension WorkOS.Event.AuthenticationRadarRiskDetected.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationRadarRiskDetected.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationRadarRiskDetected.Data.Action {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "signup": .signup
            case "login": .login
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .signup: "signup"
        case .login: "login"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.AuthenticationRadarRiskDetected.Data {
    public enum Action: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case signup
        case login
        case other(String)
    }
}

extension WorkOS.Event.AuthenticationRadarRiskDetected {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AuthenticationRadarRiskDetected {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authenticationRadarRiskDetected = "authentication.radar_risk_detected"
    }
}

extension WorkOS.Event.AuthenticationRadarRiskDetected {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var authMethod: String
        public var action: WorkOS.Event.AuthenticationRadarRiskDetected.Data.Action
        public var userId: String
        public var email: String
        public var control: String?
        public var blocklistType: String?
        public var ipAddress: String?
        public var userAgent: String?
        public var radarDetectionId: String?

        public init(
            authMethod: String,
            action: WorkOS.Event.AuthenticationRadarRiskDetected.Data.Action,
            userId: String,
            email: String,
            control: String? = nil,
            blocklistType: String? = nil,
            ipAddress: String? = nil,
            userAgent: String? = nil,
            radarDetectionId: String? = nil
        ) {
            self.authMethod = authMethod
            self.action = action
            self.userId = userId
            self.email = email
            self.control = control
            self.blocklistType = blocklistType
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.radarDetectionId = radarDetectionId
        }
    }
}

extension WorkOS.Event.AuthenticationReauthenticationSucceeded.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationReauthenticationSucceeded.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationReauthenticationSucceeded.Data.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationReauthenticationSucceeded.Data.Status {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationReauthenticationSucceeded.Data {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case reauthentication
    }
}

extension WorkOS.Event.AuthenticationReauthenticationSucceeded.Data {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case succeeded
    }
}

extension WorkOS.Event.AuthenticationReauthenticationSucceeded {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AuthenticationReauthenticationSucceeded {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authenticationReauthenticationSucceeded = "authentication.reauthentication_succeeded"
    }
}

extension WorkOS.Event.AuthenticationReauthenticationSucceeded {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let type: WorkOS.Event.AuthenticationReauthenticationSucceeded.Data.TypeValue
        public let status: WorkOS.Event.AuthenticationReauthenticationSucceeded.Data.Status
        public var userId: String
        public var email: String
        public var ipAddress: String?
        public var userAgent: String?

        public init(userId: String, email: String, ipAddress: String? = nil, userAgent: String? = nil) {
            self.userId = userId
            self.email = email
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.type = .reauthentication
            self.status = .succeeded
        }

        private init(
            type: WorkOS.Event.AuthenticationReauthenticationSucceeded.Data.TypeValue,
            status: WorkOS.Event.AuthenticationReauthenticationSucceeded.Data.Status,
            userId: String,
            email: String,
            ipAddress: String?,
            userAgent: String?
        ) {
            self.type = type
            self.status = status
            self.userId = userId
            self.email = email
            self.ipAddress = ipAddress
            self.userAgent = userAgent
        }
    }
}

extension WorkOS.Event.AuthenticationSsoFailed.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationSsoFailed.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationSsoFailed.Data.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationSsoFailed.Data.Status {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationSsoFailed.Data {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sso
    }
}

extension WorkOS.Event.AuthenticationSsoFailed.Data {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case failed
    }
}

extension WorkOS.Event.AuthenticationSsoFailed.Data {
    @Coded(keys: .snake)
    public struct Sso: Hashable, Sendable, JSON.Coded {
        public var organizationId: String?
        public var connectionId: String?
        public var sessionId: String?

        public init(organizationId: String? = nil, connectionId: String? = nil, sessionId: String? = nil) {
            self.organizationId = organizationId
            self.connectionId = connectionId
            self.sessionId = sessionId
        }
    }
}

extension WorkOS.Event.AuthenticationSsoFailed.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String
        public var radarDetectionId: String?

        public init(code: String, message: String, radarDetectionId: String? = nil) {
            self.code = code
            self.message = message
            self.radarDetectionId = radarDetectionId
        }
    }
}

extension WorkOS.Event.AuthenticationSsoFailed {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AuthenticationSsoFailed {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authenticationSsoFailed = "authentication.sso_failed"
    }
}

extension WorkOS.Event.AuthenticationSsoFailed {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let type: WorkOS.Event.AuthenticationSsoFailed.Data.TypeValue
        public let status: WorkOS.Event.AuthenticationSsoFailed.Data.Status
        public var sso: WorkOS.Event.AuthenticationSsoFailed.Data.Sso
        public var error: WorkOS.Event.AuthenticationSsoFailed.Data.Error
        public var ipAddress: String?
        public var userAgent: String?
        public var userId: String?
        public var email: String?

        public init(
            sso: WorkOS.Event.AuthenticationSsoFailed.Data.Sso,
            error: WorkOS.Event.AuthenticationSsoFailed.Data.Error,
            ipAddress: String? = nil,
            userAgent: String? = nil,
            userId: String? = nil,
            email: String? = nil
        ) {
            self.sso = sso
            self.error = error
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.userId = userId
            self.email = email
            self.type = .sso
            self.status = .failed
        }

        private init(
            type: WorkOS.Event.AuthenticationSsoFailed.Data.TypeValue,
            status: WorkOS.Event.AuthenticationSsoFailed.Data.Status,
            sso: WorkOS.Event.AuthenticationSsoFailed.Data.Sso,
            error: WorkOS.Event.AuthenticationSsoFailed.Data.Error,
            ipAddress: String?,
            userAgent: String?,
            userId: String?,
            email: String?
        ) {
            self.type = type
            self.status = status
            self.sso = sso
            self.error = error
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.userId = userId
            self.email = email
        }
    }
}

extension WorkOS.Event.AuthenticationSsoStarted.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationSsoStarted.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationSsoStarted.Data.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationSsoStarted.Data.Status {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationSsoStarted.Data {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sso
    }
}

extension WorkOS.Event.AuthenticationSsoStarted.Data {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case started
    }
}

extension WorkOS.Event.AuthenticationSsoStarted.Data {
    @Coded(keys: .snake)
    public struct Sso: Hashable, Sendable, JSON.Coded {
        public var organizationId: String?
        public var connectionId: String?
        public var sessionId: String?

        public init(organizationId: String? = nil, connectionId: String? = nil, sessionId: String? = nil) {
            self.organizationId = organizationId
            self.connectionId = connectionId
            self.sessionId = sessionId
        }
    }
}

extension WorkOS.Event.AuthenticationSsoStarted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AuthenticationSsoStarted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authenticationSsoStarted = "authentication.sso_started"
    }
}

extension WorkOS.Event.AuthenticationSsoStarted {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let type: WorkOS.Event.AuthenticationSsoStarted.Data.TypeValue
        public let status: WorkOS.Event.AuthenticationSsoStarted.Data.Status
        public var sso: WorkOS.Event.AuthenticationSsoStarted.Data.Sso
        public var ipAddress: String?
        public var userAgent: String?
        public var userId: String?
        public var email: String?

        public init(sso: WorkOS.Event.AuthenticationSsoStarted.Data.Sso, ipAddress: String? = nil, userAgent: String? = nil, userId: String? = nil, email: String? = nil) {
            self.sso = sso
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.userId = userId
            self.email = email
            self.type = .sso
            self.status = .started
        }

        private init(
            type: WorkOS.Event.AuthenticationSsoStarted.Data.TypeValue,
            status: WorkOS.Event.AuthenticationSsoStarted.Data.Status,
            sso: WorkOS.Event.AuthenticationSsoStarted.Data.Sso,
            ipAddress: String?,
            userAgent: String?,
            userId: String?,
            email: String?
        ) {
            self.type = type
            self.status = status
            self.sso = sso
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.userId = userId
            self.email = email
        }
    }
}

extension WorkOS.Event.AuthenticationSsoSucceeded.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationSsoSucceeded.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationSsoSucceeded.Data.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationSsoSucceeded.Data.Status {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationSsoSucceeded.Data {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sso
    }
}

extension WorkOS.Event.AuthenticationSsoSucceeded.Data {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case succeeded
    }
}

extension WorkOS.Event.AuthenticationSsoSucceeded.Data {
    @Coded(keys: .snake)
    public struct Sso: Hashable, Sendable, JSON.Coded {
        public var organizationId: String?
        public var connectionId: String?
        public var sessionId: String?

        public init(organizationId: String? = nil, connectionId: String? = nil, sessionId: String? = nil) {
            self.organizationId = organizationId
            self.connectionId = connectionId
            self.sessionId = sessionId
        }
    }
}

extension WorkOS.Event.AuthenticationSsoSucceeded {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AuthenticationSsoSucceeded {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authenticationSsoSucceeded = "authentication.sso_succeeded"
    }
}

extension WorkOS.Event.AuthenticationSsoSucceeded {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let type: WorkOS.Event.AuthenticationSsoSucceeded.Data.TypeValue
        public let status: WorkOS.Event.AuthenticationSsoSucceeded.Data.Status
        public var email: String
        public var sso: WorkOS.Event.AuthenticationSsoSucceeded.Data.Sso
        public var ipAddress: String?
        public var userAgent: String?
        public var userId: String?

        public init(email: String, sso: WorkOS.Event.AuthenticationSsoSucceeded.Data.Sso, ipAddress: String? = nil, userAgent: String? = nil, userId: String? = nil) {
            self.email = email
            self.sso = sso
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.userId = userId
            self.type = .sso
            self.status = .succeeded
        }

        private init(
            type: WorkOS.Event.AuthenticationSsoSucceeded.Data.TypeValue,
            status: WorkOS.Event.AuthenticationSsoSucceeded.Data.Status,
            email: String,
            sso: WorkOS.Event.AuthenticationSsoSucceeded.Data.Sso,
            ipAddress: String?,
            userAgent: String?,
            userId: String?
        ) {
            self.type = type
            self.status = status
            self.email = email
            self.sso = sso
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.userId = userId
        }
    }
}

extension WorkOS.Event.AuthenticationSsoTimedOut.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationSsoTimedOut.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationSsoTimedOut.Data.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationSsoTimedOut.Data.Status {
    public var description: String { rawValue }
}

extension WorkOS.Event.AuthenticationSsoTimedOut.Data {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sso
    }
}

extension WorkOS.Event.AuthenticationSsoTimedOut.Data {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case timedOut = "timed_out"
    }
}

extension WorkOS.Event.AuthenticationSsoTimedOut.Data {
    @Coded(keys: .snake)
    public struct Sso: Hashable, Sendable, JSON.Coded {
        public var organizationId: String?
        public var connectionId: String?
        public var sessionId: String?

        public init(organizationId: String? = nil, connectionId: String? = nil, sessionId: String? = nil) {
            self.organizationId = organizationId
            self.connectionId = connectionId
            self.sessionId = sessionId
        }
    }
}

extension WorkOS.Event.AuthenticationSsoTimedOut.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Error: Hashable, Sendable, JSON.Coded {
        public var code: String
        public var message: String
        public var radarDetectionId: String?

        public init(code: String, message: String, radarDetectionId: String? = nil) {
            self.code = code
            self.message = message
            self.radarDetectionId = radarDetectionId
        }
    }
}

extension WorkOS.Event.AuthenticationSsoTimedOut {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.AuthenticationSsoTimedOut {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authenticationSsoTimedOut = "authentication.sso_timed_out"
    }
}

extension WorkOS.Event.AuthenticationSsoTimedOut {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let type: WorkOS.Event.AuthenticationSsoTimedOut.Data.TypeValue
        public let status: WorkOS.Event.AuthenticationSsoTimedOut.Data.Status
        public var sso: WorkOS.Event.AuthenticationSsoTimedOut.Data.Sso
        public var error: WorkOS.Event.AuthenticationSsoTimedOut.Data.Error
        public var ipAddress: String?
        public var userAgent: String?
        public var userId: String?
        public var email: String?

        public init(
            sso: WorkOS.Event.AuthenticationSsoTimedOut.Data.Sso,
            error: WorkOS.Event.AuthenticationSsoTimedOut.Data.Error,
            ipAddress: String? = nil,
            userAgent: String? = nil,
            userId: String? = nil,
            email: String? = nil
        ) {
            self.sso = sso
            self.error = error
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.userId = userId
            self.email = email
            self.type = .sso
            self.status = .timedOut
        }

        private init(
            type: WorkOS.Event.AuthenticationSsoTimedOut.Data.TypeValue,
            status: WorkOS.Event.AuthenticationSsoTimedOut.Data.Status,
            sso: WorkOS.Event.AuthenticationSsoTimedOut.Data.Sso,
            error: WorkOS.Event.AuthenticationSsoTimedOut.Data.Error,
            ipAddress: String?,
            userAgent: String?,
            userId: String?,
            email: String?
        ) {
            self.type = type
            self.status = status
            self.sso = sso
            self.error = error
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.userId = userId
            self.email = email
        }
    }
}

extension WorkOS.Event.ConnectionActivated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ConnectionActivated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.ConnectionActivated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ConnectionActivated.Data.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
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
        case .draft: "draft"
        case .active: "active"
        case .validating: "validating"
        case .inactive: "inactive"
        case .deleting: "deleting"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.ConnectionActivated.Data.ConnectionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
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

extension WorkOS.Event.ConnectionActivated.Data.Status {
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

extension WorkOS.Event.ConnectionActivated.Data.Domains.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ConnectionActivated.Data.Domains {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectionDomain = "connection_domain"
    }
}

extension WorkOS.Event.ConnectionActivated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connection
    }
}

extension WorkOS.Event.ConnectionActivated.Data {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case active
        case validating
        case inactive
        case deleting
        case other(String)
    }
}

extension WorkOS.Event.ConnectionActivated.Data {
    public enum ConnectionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension WorkOS.Event.ConnectionActivated.Data {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case linked
        case unlinked
        case other(String)
    }
}

extension WorkOS.Event.ConnectionActivated.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domains: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ConnectionActivated.Data.Domains.Object
        public var id: String
        public var domain: String

        public init(id: String, domain: String) {
            self.id = id
            self.domain = domain
            self.object = .connectionDomain
        }

        private init(object: WorkOS.Event.ConnectionActivated.Data.Domains.Object, id: String, domain: String) {
            self.object = object
            self.id = id
            self.domain = domain
        }
    }
}

extension WorkOS.Event.ConnectionActivated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.ConnectionActivated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectionActivated = "connection.activated"
    }
}

extension WorkOS.Event.ConnectionActivated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ConnectionActivated.Data.Object
        public var id: String
        public var state: WorkOS.Event.ConnectionActivated.Data.State
        public var name: String
        public var connectionType: WorkOS.Event.ConnectionActivated.Data.ConnectionType
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var externalKey: String
        public var status: WorkOS.Event.ConnectionActivated.Data.Status
        public var domains: [WorkOS.Event.ConnectionActivated.Data.Domains]
        public var organizationId: String?

        public init(
            id: String,
            state: WorkOS.Event.ConnectionActivated.Data.State,
            name: String,
            connectionType: WorkOS.Event.ConnectionActivated.Data.ConnectionType,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            externalKey: String,
            status: WorkOS.Event.ConnectionActivated.Data.Status,
            domains: [WorkOS.Event.ConnectionActivated.Data.Domains],
            organizationId: String? = nil
        ) {
            self.id = id
            self.state = state
            self.name = name
            self.connectionType = connectionType
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.externalKey = externalKey
            self.status = status
            self.domains = domains
            self.organizationId = organizationId
            self.object = .connection
        }

        private init(
            object: WorkOS.Event.ConnectionActivated.Data.Object,
            id: String,
            state: WorkOS.Event.ConnectionActivated.Data.State,
            name: String,
            connectionType: WorkOS.Event.ConnectionActivated.Data.ConnectionType,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            externalKey: String,
            status: WorkOS.Event.ConnectionActivated.Data.Status,
            domains: [WorkOS.Event.ConnectionActivated.Data.Domains],
            organizationId: String?
        ) {
            self.object = object
            self.id = id
            self.state = state
            self.name = name
            self.connectionType = connectionType
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.externalKey = externalKey
            self.status = status
            self.domains = domains
            self.organizationId = organizationId
        }
    }
}

extension WorkOS.Event.ConnectionDeactivated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ConnectionDeactivated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.ConnectionDeactivated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ConnectionDeactivated.Data.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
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
        case .draft: "draft"
        case .active: "active"
        case .validating: "validating"
        case .inactive: "inactive"
        case .deleting: "deleting"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.ConnectionDeactivated.Data.ConnectionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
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

extension WorkOS.Event.ConnectionDeactivated.Data.Status {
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

extension WorkOS.Event.ConnectionDeactivated.Data.Domains.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ConnectionDeactivated.Data.Domains {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectionDomain = "connection_domain"
    }
}

extension WorkOS.Event.ConnectionDeactivated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connection
    }
}

extension WorkOS.Event.ConnectionDeactivated.Data {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case active
        case validating
        case inactive
        case deleting
        case other(String)
    }
}

extension WorkOS.Event.ConnectionDeactivated.Data {
    public enum ConnectionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension WorkOS.Event.ConnectionDeactivated.Data {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case linked
        case unlinked
        case other(String)
    }
}

extension WorkOS.Event.ConnectionDeactivated.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domains: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ConnectionDeactivated.Data.Domains.Object
        public var id: String
        public var domain: String

        public init(id: String, domain: String) {
            self.id = id
            self.domain = domain
            self.object = .connectionDomain
        }

        private init(object: WorkOS.Event.ConnectionDeactivated.Data.Domains.Object, id: String, domain: String) {
            self.object = object
            self.id = id
            self.domain = domain
        }
    }
}

extension WorkOS.Event.ConnectionDeactivated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.ConnectionDeactivated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectionDeactivated = "connection.deactivated"
    }
}

extension WorkOS.Event.ConnectionDeactivated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ConnectionDeactivated.Data.Object
        public var id: String
        public var state: WorkOS.Event.ConnectionDeactivated.Data.State
        public var name: String
        public var connectionType: WorkOS.Event.ConnectionDeactivated.Data.ConnectionType
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var externalKey: String
        public var status: WorkOS.Event.ConnectionDeactivated.Data.Status
        public var domains: [WorkOS.Event.ConnectionDeactivated.Data.Domains]
        public var organizationId: String?

        public init(
            id: String,
            state: WorkOS.Event.ConnectionDeactivated.Data.State,
            name: String,
            connectionType: WorkOS.Event.ConnectionDeactivated.Data.ConnectionType,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            externalKey: String,
            status: WorkOS.Event.ConnectionDeactivated.Data.Status,
            domains: [WorkOS.Event.ConnectionDeactivated.Data.Domains],
            organizationId: String? = nil
        ) {
            self.id = id
            self.state = state
            self.name = name
            self.connectionType = connectionType
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.externalKey = externalKey
            self.status = status
            self.domains = domains
            self.organizationId = organizationId
            self.object = .connection
        }

        private init(
            object: WorkOS.Event.ConnectionDeactivated.Data.Object,
            id: String,
            state: WorkOS.Event.ConnectionDeactivated.Data.State,
            name: String,
            connectionType: WorkOS.Event.ConnectionDeactivated.Data.ConnectionType,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            externalKey: String,
            status: WorkOS.Event.ConnectionDeactivated.Data.Status,
            domains: [WorkOS.Event.ConnectionDeactivated.Data.Domains],
            organizationId: String?
        ) {
            self.object = object
            self.id = id
            self.state = state
            self.name = name
            self.connectionType = connectionType
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.externalKey = externalKey
            self.status = status
            self.domains = domains
            self.organizationId = organizationId
        }
    }
}

extension WorkOS.Event.ConnectionDeleted.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ConnectionDeleted.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.ConnectionDeleted.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ConnectionDeleted.Data.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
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
        case .draft: "draft"
        case .active: "active"
        case .validating: "validating"
        case .inactive: "inactive"
        case .deleting: "deleting"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.ConnectionDeleted.Data.ConnectionType {
    public init(rawValue: String) {
        self =
            switch rawValue {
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

extension WorkOS.Event.ConnectionDeleted.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connection
    }
}

extension WorkOS.Event.ConnectionDeleted.Data {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case active
        case validating
        case inactive
        case deleting
        case other(String)
    }
}

extension WorkOS.Event.ConnectionDeleted.Data {
    public enum ConnectionType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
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

extension WorkOS.Event.ConnectionDeleted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.ConnectionDeleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectionDeleted = "connection.deleted"
    }
}

extension WorkOS.Event.ConnectionDeleted {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ConnectionDeleted.Data.Object
        public var id: String
        public var state: WorkOS.Event.ConnectionDeleted.Data.State
        public var name: String
        public var connectionType: WorkOS.Event.ConnectionDeleted.Data.ConnectionType
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var organizationId: String?

        public init(
            id: String,
            state: WorkOS.Event.ConnectionDeleted.Data.State,
            name: String,
            connectionType: WorkOS.Event.ConnectionDeleted.Data.ConnectionType,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            organizationId: String? = nil
        ) {
            self.id = id
            self.state = state
            self.name = name
            self.connectionType = connectionType
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.organizationId = organizationId
            self.object = .connection
        }

        private init(
            object: WorkOS.Event.ConnectionDeleted.Data.Object,
            id: String,
            state: WorkOS.Event.ConnectionDeleted.Data.State,
            name: String,
            connectionType: WorkOS.Event.ConnectionDeleted.Data.ConnectionType,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            organizationId: String?
        ) {
            self.object = object
            self.id = id
            self.state = state
            self.name = name
            self.connectionType = connectionType
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.organizationId = organizationId
        }
    }
}

extension WorkOS.Event.ConnectionSamlCertificateRenewalRequired.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ConnectionSamlCertificateRenewalRequired.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.ConnectionSamlCertificateRenewalRequired.Data.Certificate.CertificateType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ResponseSigning": .responseSigning
            case "RequestSigning": .requestSigning
            case "ResponseEncryption": .responseEncryption
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .responseSigning: "ResponseSigning"
        case .requestSigning: "RequestSigning"
        case .responseEncryption: "ResponseEncryption"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.ConnectionSamlCertificateRenewalRequired.Data.Certificate {
    public enum CertificateType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case responseSigning
        case requestSigning
        case responseEncryption
        case other(String)
    }
}

extension WorkOS.Event.ConnectionSamlCertificateRenewalRequired.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Connection: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var organizationId: String?

        public init(id: String, organizationId: String? = nil) {
            self.id = id
            self.organizationId = organizationId
        }
    }
}

extension WorkOS.Event.ConnectionSamlCertificateRenewalRequired.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Certificate: Hashable, Sendable, JSON.Coded {
        public var certificateType: WorkOS.Event.ConnectionSamlCertificateRenewalRequired.Data.Certificate.CertificateType
        public var expiryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var isExpired: Bool

        public init(certificateType: WorkOS.Event.ConnectionSamlCertificateRenewalRequired.Data.Certificate.CertificateType, expiryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, isExpired: Bool) {
            self.certificateType = certificateType
            self.expiryDate = expiryDate
            self.isExpired = isExpired
        }
    }
}

extension WorkOS.Event.ConnectionSamlCertificateRenewalRequired {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.ConnectionSamlCertificateRenewalRequired {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectionSamlCertificateRenewalRequired = "connection.saml_certificate_renewal_required"
    }
}

extension WorkOS.Event.ConnectionSamlCertificateRenewalRequired {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var connection: WorkOS.Event.ConnectionSamlCertificateRenewalRequired.Data.Connection
        public var certificate: WorkOS.Event.ConnectionSamlCertificateRenewalRequired.Data.Certificate
        public var daysUntilExpiry: Int64

        public init(
            connection: WorkOS.Event.ConnectionSamlCertificateRenewalRequired.Data.Connection,
            certificate: WorkOS.Event.ConnectionSamlCertificateRenewalRequired.Data.Certificate,
            daysUntilExpiry: Int64
        ) {
            self.connection = connection
            self.certificate = certificate
            self.daysUntilExpiry = daysUntilExpiry
        }
    }
}

extension WorkOS.Event.ConnectionSamlCertificateRenewed.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ConnectionSamlCertificateRenewed.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.ConnectionSamlCertificateRenewed.Data.Certificate.CertificateType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ResponseSigning": .responseSigning
            case "RequestSigning": .requestSigning
            case "ResponseEncryption": .responseEncryption
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .responseSigning: "ResponseSigning"
        case .requestSigning: "RequestSigning"
        case .responseEncryption: "ResponseEncryption"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.ConnectionSamlCertificateRenewed.Data.Certificate {
    public enum CertificateType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case responseSigning
        case requestSigning
        case responseEncryption
        case other(String)
    }
}

extension WorkOS.Event.ConnectionSamlCertificateRenewed.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Connection: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var organizationId: String?

        public init(id: String, organizationId: String? = nil) {
            self.id = id
            self.organizationId = organizationId
        }
    }
}

extension WorkOS.Event.ConnectionSamlCertificateRenewed.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Certificate: Hashable, Sendable, JSON.Coded {
        public var certificateType: WorkOS.Event.ConnectionSamlCertificateRenewed.Data.Certificate.CertificateType
        public var expiryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(certificateType: WorkOS.Event.ConnectionSamlCertificateRenewed.Data.Certificate.CertificateType, expiryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.certificateType = certificateType
            self.expiryDate = expiryDate
        }
    }
}

extension WorkOS.Event.ConnectionSamlCertificateRenewed {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.ConnectionSamlCertificateRenewed {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectionSamlCertificateRenewed = "connection.saml_certificate_renewed"
    }
}

extension WorkOS.Event.ConnectionSamlCertificateRenewed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var connection: WorkOS.Event.ConnectionSamlCertificateRenewed.Data.Connection
        public var certificate: WorkOS.Event.ConnectionSamlCertificateRenewed.Data.Certificate
        public var renewedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            connection: WorkOS.Event.ConnectionSamlCertificateRenewed.Data.Connection,
            certificate: WorkOS.Event.ConnectionSamlCertificateRenewed.Data.Certificate,
            renewedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.connection = connection
            self.certificate = certificate
            self.renewedAt = renewedAt
        }
    }
}

extension WorkOS.Event.ConnectionSamlCertificateReplaced.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ConnectionSamlCertificateReplaced.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.ConnectionSamlCertificateReplaced.Data.Certificate.CertificateType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ResponseSigning": .responseSigning
            case "RequestSigning": .requestSigning
            case "ResponseEncryption": .responseEncryption
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .responseSigning: "ResponseSigning"
        case .requestSigning: "RequestSigning"
        case .responseEncryption: "ResponseEncryption"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.ConnectionSamlCertificateReplaced.Data.Certificate {
    public enum CertificateType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case responseSigning
        case requestSigning
        case responseEncryption
        case other(String)
    }
}

extension WorkOS.Event.ConnectionSamlCertificateReplaced.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Connection: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var organizationId: String?

        public init(id: String, organizationId: String? = nil) {
            self.id = id
            self.organizationId = organizationId
        }
    }
}

extension WorkOS.Event.ConnectionSamlCertificateReplaced.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Certificate: Hashable, Sendable, JSON.Coded {
        public var certificateType: WorkOS.Event.ConnectionSamlCertificateReplaced.Data.Certificate.CertificateType
        public var expiryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var previousExpiryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            certificateType: WorkOS.Event.ConnectionSamlCertificateReplaced.Data.Certificate.CertificateType,
            expiryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            previousExpiryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.certificateType = certificateType
            self.expiryDate = expiryDate
            self.previousExpiryDate = previousExpiryDate
        }
    }
}

extension WorkOS.Event.ConnectionSamlCertificateReplaced {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.ConnectionSamlCertificateReplaced {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectionSamlCertificateReplaced = "connection.saml_certificate_replaced"
    }
}

extension WorkOS.Event.ConnectionSamlCertificateReplaced {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var connection: WorkOS.Event.ConnectionSamlCertificateReplaced.Data.Connection
        public var certificate: WorkOS.Event.ConnectionSamlCertificateReplaced.Data.Certificate
        public var replacedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            connection: WorkOS.Event.ConnectionSamlCertificateReplaced.Data.Connection,
            certificate: WorkOS.Event.ConnectionSamlCertificateReplaced.Data.Certificate,
            replacedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.connection = connection
            self.certificate = certificate
            self.replacedAt = replacedAt
        }
    }
}

extension WorkOS.Event.ConnectionSamlCertificateRetired.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ConnectionSamlCertificateRetired.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.ConnectionSamlCertificateRetired.Data.Certificate.CertificateType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "ResponseSigning": .responseSigning
            case "RequestSigning": .requestSigning
            case "ResponseEncryption": .responseEncryption
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .responseSigning: "ResponseSigning"
        case .requestSigning: "RequestSigning"
        case .responseEncryption: "ResponseEncryption"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.ConnectionSamlCertificateRetired.Data.Certificate {
    public enum CertificateType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case responseSigning
        case requestSigning
        case responseEncryption
        case other(String)
    }
}

extension WorkOS.Event.ConnectionSamlCertificateRetired.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Connection: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var organizationId: String?

        public init(id: String, organizationId: String? = nil) {
            self.id = id
            self.organizationId = organizationId
        }
    }
}

extension WorkOS.Event.ConnectionSamlCertificateRetired.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Certificate: Hashable, Sendable, JSON.Coded {
        public var certificateType: WorkOS.Event.ConnectionSamlCertificateRetired.Data.Certificate.CertificateType
        public var expiryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(certificateType: WorkOS.Event.ConnectionSamlCertificateRetired.Data.Certificate.CertificateType, expiryDate: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.certificateType = certificateType
            self.expiryDate = expiryDate
        }
    }
}

extension WorkOS.Event.ConnectionSamlCertificateRetired {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.ConnectionSamlCertificateRetired {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectionSamlCertificateRetired = "connection.saml_certificate_retired"
    }
}

extension WorkOS.Event.ConnectionSamlCertificateRetired {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var connection: WorkOS.Event.ConnectionSamlCertificateRetired.Data.Connection
        public var certificate: WorkOS.Event.ConnectionSamlCertificateRetired.Data.Certificate
        public var retiredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            connection: WorkOS.Event.ConnectionSamlCertificateRetired.Data.Connection,
            certificate: WorkOS.Event.ConnectionSamlCertificateRetired.Data.Certificate,
            retiredAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.connection = connection
            self.certificate = certificate
            self.retiredAt = retiredAt
        }
    }
}

extension WorkOS.Event.DsyncActivated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.DsyncActivated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.DsyncActivated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.DsyncActivated.Data.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authentik scim v2.0": .authentikScimV20
            case "azure scim v2.0": .azureScimV20
            case "bamboohr": .bamboohr
            case "breathe hr": .breatheHr
            case "cezanne hr": .cezanneHr
            case "cyberark scim v2.0": .cyberarkScimV20
            case "fourth hr": .fourthHr
            case "generic scim v2.0": .genericScimV20
            case "gsuite directory": .gsuiteDirectory
            case "gusto": .gusto
            case "hibob": .hibob
            case "jump cloud scim v2.0": .jumpCloudScimV20
            case "okta scim v2.0": .oktaScimV20
            case "onelogin scim v2.0": .oneloginScimV20
            case "people hr": .peopleHr
            case "personio": .personio
            case "pingfederate scim v2.0": .pingfederateScimV20
            case "rippling scim v2.0": .ripplingScimV20
            case "rippling": .rippling
            case "sailpoint scim v2.0": .sailpointScimV20
            case "s3": .s3
            case "sftp": .sftp
            case "sftp workday": .sftpWorkday
            case "workday": .workday
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authentikScimV20: "authentik scim v2.0"
        case .azureScimV20: "azure scim v2.0"
        case .bamboohr: "bamboohr"
        case .breatheHr: "breathe hr"
        case .cezanneHr: "cezanne hr"
        case .cyberarkScimV20: "cyberark scim v2.0"
        case .fourthHr: "fourth hr"
        case .genericScimV20: "generic scim v2.0"
        case .gsuiteDirectory: "gsuite directory"
        case .gusto: "gusto"
        case .hibob: "hibob"
        case .jumpCloudScimV20: "jump cloud scim v2.0"
        case .oktaScimV20: "okta scim v2.0"
        case .oneloginScimV20: "onelogin scim v2.0"
        case .peopleHr: "people hr"
        case .personio: "personio"
        case .pingfederateScimV20: "pingfederate scim v2.0"
        case .ripplingScimV20: "rippling scim v2.0"
        case .rippling: "rippling"
        case .sailpointScimV20: "sailpoint scim v2.0"
        case .s3: "s3"
        case .sftp: "sftp"
        case .sftpWorkday: "sftp workday"
        case .workday: "workday"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.DsyncActivated.Data.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "validating": .validating
            case "invalid_credentials": .invalidCredentials
            case "inactive": .inactive
            case "deleting": .deleting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .validating: "validating"
        case .invalidCredentials: "invalid_credentials"
        case .inactive: "inactive"
        case .deleting: "deleting"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.DsyncActivated.Data.Domains.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.DsyncActivated.Data.Domains {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationDomain = "organization_domain"
    }
}

extension WorkOS.Event.DsyncActivated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case directory
    }
}

extension WorkOS.Event.DsyncActivated.Data {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authentikScimV20
        case azureScimV20
        case bamboohr
        case breatheHr
        case cezanneHr
        case cyberarkScimV20
        case fourthHr
        case genericScimV20
        case gsuiteDirectory
        case gusto
        case hibob
        case jumpCloudScimV20
        case oktaScimV20
        case oneloginScimV20
        case peopleHr
        case personio
        case pingfederateScimV20
        case ripplingScimV20
        case rippling
        case sailpointScimV20
        case s3
        case sftp
        case sftpWorkday
        case workday
        case other(String)
    }
}

extension WorkOS.Event.DsyncActivated.Data {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case validating
        case invalidCredentials
        case inactive
        case deleting
        case other(String)
    }
}

extension WorkOS.Event.DsyncActivated.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domains: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.DsyncActivated.Data.Domains.Object
        public var id: String
        public var domain: String

        public init(id: String, domain: String) {
            self.id = id
            self.domain = domain
            self.object = .organizationDomain
        }

        private init(object: WorkOS.Event.DsyncActivated.Data.Domains.Object, id: String, domain: String) {
            self.object = object
            self.id = id
            self.domain = domain
        }
    }
}

extension WorkOS.Event.DsyncActivated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.DsyncActivated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dsyncActivated = "dsync.activated"
    }
}

extension WorkOS.Event.DsyncActivated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.DsyncActivated.Data.Object
        public var id: String
        public var type: WorkOS.Event.DsyncActivated.Data.TypeValue
        public var state: WorkOS.Event.DsyncActivated.Data.State
        public var name: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var externalKey: String
        public var domains: [WorkOS.Event.DsyncActivated.Data.Domains]
        public var organizationId: String?

        public init(
            id: String,
            type: WorkOS.Event.DsyncActivated.Data.TypeValue,
            state: WorkOS.Event.DsyncActivated.Data.State,
            name: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            externalKey: String,
            domains: [WorkOS.Event.DsyncActivated.Data.Domains],
            organizationId: String? = nil
        ) {
            self.id = id
            self.type = type
            self.state = state
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.externalKey = externalKey
            self.domains = domains
            self.organizationId = organizationId
            self.object = .directory
        }

        private init(
            object: WorkOS.Event.DsyncActivated.Data.Object,
            id: String,
            type: WorkOS.Event.DsyncActivated.Data.TypeValue,
            state: WorkOS.Event.DsyncActivated.Data.State,
            name: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            externalKey: String,
            domains: [WorkOS.Event.DsyncActivated.Data.Domains],
            organizationId: String?
        ) {
            self.object = object
            self.id = id
            self.type = type
            self.state = state
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.externalKey = externalKey
            self.domains = domains
            self.organizationId = organizationId
        }
    }
}

extension WorkOS.Event.DsyncDeleted.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.DsyncDeleted.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.DsyncDeleted.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.DsyncDeleted.Data.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authentik scim v2.0": .authentikScimV20
            case "azure scim v2.0": .azureScimV20
            case "bamboohr": .bamboohr
            case "breathe hr": .breatheHr
            case "cezanne hr": .cezanneHr
            case "cyberark scim v2.0": .cyberarkScimV20
            case "fourth hr": .fourthHr
            case "generic scim v2.0": .genericScimV20
            case "gsuite directory": .gsuiteDirectory
            case "gusto": .gusto
            case "hibob": .hibob
            case "jump cloud scim v2.0": .jumpCloudScimV20
            case "okta scim v2.0": .oktaScimV20
            case "onelogin scim v2.0": .oneloginScimV20
            case "people hr": .peopleHr
            case "personio": .personio
            case "pingfederate scim v2.0": .pingfederateScimV20
            case "rippling scim v2.0": .ripplingScimV20
            case "rippling": .rippling
            case "sailpoint scim v2.0": .sailpointScimV20
            case "s3": .s3
            case "sftp": .sftp
            case "sftp workday": .sftpWorkday
            case "workday": .workday
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authentikScimV20: "authentik scim v2.0"
        case .azureScimV20: "azure scim v2.0"
        case .bamboohr: "bamboohr"
        case .breatheHr: "breathe hr"
        case .cezanneHr: "cezanne hr"
        case .cyberarkScimV20: "cyberark scim v2.0"
        case .fourthHr: "fourth hr"
        case .genericScimV20: "generic scim v2.0"
        case .gsuiteDirectory: "gsuite directory"
        case .gusto: "gusto"
        case .hibob: "hibob"
        case .jumpCloudScimV20: "jump cloud scim v2.0"
        case .oktaScimV20: "okta scim v2.0"
        case .oneloginScimV20: "onelogin scim v2.0"
        case .peopleHr: "people hr"
        case .personio: "personio"
        case .pingfederateScimV20: "pingfederate scim v2.0"
        case .ripplingScimV20: "rippling scim v2.0"
        case .rippling: "rippling"
        case .sailpointScimV20: "sailpoint scim v2.0"
        case .s3: "s3"
        case .sftp: "sftp"
        case .sftpWorkday: "sftp workday"
        case .workday: "workday"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.DsyncDeleted.Data.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "validating": .validating
            case "invalid_credentials": .invalidCredentials
            case "inactive": .inactive
            case "deleting": .deleting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .validating: "validating"
        case .invalidCredentials: "invalid_credentials"
        case .inactive: "inactive"
        case .deleting: "deleting"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.DsyncDeleted.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case directory
    }
}

extension WorkOS.Event.DsyncDeleted.Data {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authentikScimV20
        case azureScimV20
        case bamboohr
        case breatheHr
        case cezanneHr
        case cyberarkScimV20
        case fourthHr
        case genericScimV20
        case gsuiteDirectory
        case gusto
        case hibob
        case jumpCloudScimV20
        case oktaScimV20
        case oneloginScimV20
        case peopleHr
        case personio
        case pingfederateScimV20
        case ripplingScimV20
        case rippling
        case sailpointScimV20
        case s3
        case sftp
        case sftpWorkday
        case workday
        case other(String)
    }
}

extension WorkOS.Event.DsyncDeleted.Data {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case validating
        case invalidCredentials
        case inactive
        case deleting
        case other(String)
    }
}

extension WorkOS.Event.DsyncDeleted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.DsyncDeleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dsyncDeleted = "dsync.deleted"
    }
}

extension WorkOS.Event.DsyncDeleted {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.DsyncDeleted.Data.Object
        public var id: String
        public var type: WorkOS.Event.DsyncDeleted.Data.TypeValue
        public var state: WorkOS.Event.DsyncDeleted.Data.State
        public var name: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var organizationId: String?

        public init(
            id: String,
            type: WorkOS.Event.DsyncDeleted.Data.TypeValue,
            state: WorkOS.Event.DsyncDeleted.Data.State,
            name: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            organizationId: String? = nil
        ) {
            self.id = id
            self.type = type
            self.state = state
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.organizationId = organizationId
            self.object = .directory
        }

        private init(
            object: WorkOS.Event.DsyncDeleted.Data.Object,
            id: String,
            type: WorkOS.Event.DsyncDeleted.Data.TypeValue,
            state: WorkOS.Event.DsyncDeleted.Data.State,
            name: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            organizationId: String?
        ) {
            self.object = object
            self.id = id
            self.type = type
            self.state = state
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.organizationId = organizationId
        }
    }
}

extension WorkOS.Event.DsyncGroupCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.DsyncGroupCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.DsyncGroupCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.DsyncGroupCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dsyncGroupCreated = "dsync.group.created"
    }
}

extension WorkOS.Event.DsyncGroupDeleted.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.DsyncGroupDeleted.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.DsyncGroupDeleted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.DsyncGroupDeleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dsyncGroupDeleted = "dsync.group.deleted"
    }
}

extension WorkOS.Event.DsyncGroupUpdated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.DsyncGroupUpdated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.DsyncGroupUpdated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.DsyncGroupUpdated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case directoryGroup = "directory_group"
    }
}

extension WorkOS.Event.DsyncGroupUpdated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.DsyncGroupUpdated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dsyncGroupUpdated = "dsync.group.updated"
    }
}

extension WorkOS.Event.DsyncGroupUpdated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.DsyncGroupUpdated.Data.Object
        public var id: String
        public var idpId: String
        public var directoryId: String
        public var organizationId: String
        public var name: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var rawAttributes: JSON?
        public var previousAttributes: JSON?

        public init(
            id: String,
            idpId: String,
            directoryId: String,
            organizationId: String,
            name: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            rawAttributes: JSON? = nil,
            previousAttributes: JSON? = nil
        ) {
            self.id = id
            self.idpId = idpId
            self.directoryId = directoryId
            self.organizationId = organizationId
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.rawAttributes = rawAttributes
            self.previousAttributes = previousAttributes
            self.object = .directoryGroup
        }

        private init(
            object: WorkOS.Event.DsyncGroupUpdated.Data.Object,
            id: String,
            idpId: String,
            directoryId: String,
            organizationId: String,
            name: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            rawAttributes: JSON?,
            previousAttributes: JSON?
        ) {
            self.object = object
            self.id = id
            self.idpId = idpId
            self.directoryId = directoryId
            self.organizationId = organizationId
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.rawAttributes = rawAttributes
            self.previousAttributes = previousAttributes
        }
    }
}

extension WorkOS.Event.DsyncTokenCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.DsyncTokenCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.DsyncTokenCreated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.DsyncTokenCreated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case directoryToken = "directory_token"
    }
}

extension WorkOS.Event.DsyncTokenCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.DsyncTokenCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dsyncTokenCreated = "dsync.token.created"
    }
}

extension WorkOS.Event.DsyncTokenCreated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.DsyncTokenCreated.Data.Object
        public var id: String
        public var directoryId: String
        public var tokenSuffix: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var organizationId: String?

        public init(id: String, directoryId: String, tokenSuffix: String, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, organizationId: String? = nil) {
            self.id = id
            self.directoryId = directoryId
            self.tokenSuffix = tokenSuffix
            self.createdAt = createdAt
            self.organizationId = organizationId
            self.object = .directoryToken
        }

        private init(
            object: WorkOS.Event.DsyncTokenCreated.Data.Object,
            id: String,
            directoryId: String,
            tokenSuffix: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            organizationId: String?
        ) {
            self.object = object
            self.id = id
            self.directoryId = directoryId
            self.tokenSuffix = tokenSuffix
            self.createdAt = createdAt
            self.organizationId = organizationId
        }
    }
}

extension WorkOS.Event.DsyncTokenRevoked.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.DsyncTokenRevoked.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.DsyncTokenRevoked.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.DsyncTokenRevoked.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case directoryToken = "directory_token"
    }
}

extension WorkOS.Event.DsyncTokenRevoked {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.DsyncTokenRevoked {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dsyncTokenRevoked = "dsync.token.revoked"
    }
}

extension WorkOS.Event.DsyncTokenRevoked {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.DsyncTokenRevoked.Data.Object
        public var id: String
        public var directoryId: String
        public var tokenSuffix: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var organizationId: String?

        public init(id: String, directoryId: String, tokenSuffix: String, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, organizationId: String? = nil) {
            self.id = id
            self.directoryId = directoryId
            self.tokenSuffix = tokenSuffix
            self.createdAt = createdAt
            self.organizationId = organizationId
            self.object = .directoryToken
        }

        private init(
            object: WorkOS.Event.DsyncTokenRevoked.Data.Object,
            id: String,
            directoryId: String,
            tokenSuffix: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            organizationId: String?
        ) {
            self.object = object
            self.id = id
            self.directoryId = directoryId
            self.tokenSuffix = tokenSuffix
            self.createdAt = createdAt
            self.organizationId = organizationId
        }
    }
}

extension WorkOS.Event.DsyncGroupUserAdded.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.DsyncGroupUserAdded.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.DsyncGroupUserAdded {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.DsyncGroupUserAdded {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dsyncGroupUserAdded = "dsync.group.user_added"
    }
}

extension WorkOS.Event.DsyncGroupUserAdded {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var directoryId: String
        public var user: WorkOS.DirectoryUser
        public var group: WorkOS.DirectoryGroup

        public init(directoryId: String, user: WorkOS.DirectoryUser, group: WorkOS.DirectoryGroup) {
            self.directoryId = directoryId
            self.user = user
            self.group = group
        }
    }
}

extension WorkOS.Event.DsyncUserCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.DsyncUserCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.DsyncUserCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.DsyncUserCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dsyncUserCreated = "dsync.user.created"
    }
}

extension WorkOS.Event.DsyncUserDeleted.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.DsyncUserDeleted.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.DsyncUserDeleted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.DsyncUserDeleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dsyncUserDeleted = "dsync.user.deleted"
    }
}

extension WorkOS.Event.DsyncGroupUserRemoved.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.DsyncGroupUserRemoved.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.DsyncGroupUserRemoved {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.DsyncGroupUserRemoved {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dsyncGroupUserRemoved = "dsync.group.user_removed"
    }
}

extension WorkOS.Event.DsyncGroupUserRemoved {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var directoryId: String
        public var user: WorkOS.DirectoryUser
        public var group: WorkOS.DirectoryGroup

        public init(directoryId: String, user: WorkOS.DirectoryUser, group: WorkOS.DirectoryGroup) {
            self.directoryId = directoryId
            self.user = user
            self.group = group
        }
    }
}

extension WorkOS.Event.DsyncUserUpdated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.DsyncUserUpdated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.DsyncUserUpdated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.DsyncUserUpdated.Data.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "suspended": .suspended
            case "inactive": .inactive
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .suspended: "suspended"
        case .inactive: "inactive"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.DsyncUserUpdated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case directoryUser = "directory_user"
    }
}

extension WorkOS.Event.DsyncUserUpdated.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Emails: Hashable, Sendable, JSON.Coded {
        public var primary: Bool?
        public var type: String?
        public var value: String?

        public init(primary: Bool? = nil, type: String? = nil, value: String? = nil) {
            self.primary = primary
            self.type = type
            self.value = value
        }
    }
}

extension WorkOS.Event.DsyncUserUpdated.Data {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case suspended
        case inactive
        case other(String)
    }
}

extension WorkOS.Event.DsyncUserUpdated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.DsyncUserUpdated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dsyncUserUpdated = "dsync.user.updated"
    }
}

extension WorkOS.Event.DsyncUserUpdated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.DsyncUserUpdated.Data.Object
        public var id: String
        public var directoryId: String
        public var organizationId: String
        public var idpId: String
        public var state: WorkOS.Event.DsyncUserUpdated.Data.State
        public var rawAttributes: JSON
        public var customAttributes: JSON
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var email: String?
        public var firstName: String?
        public var lastName: String?
        public var name: String?
        public var emails: [WorkOS.Event.DsyncUserUpdated.Data.Emails]?
        public var jobTitle: String?
        public var username: String?
        public var role: WorkOS.SlimRole?
        public var roles: [WorkOS.SlimRole]?
        public var previousAttributes: JSON?

        public init(
            id: String,
            directoryId: String,
            organizationId: String,
            idpId: String,
            state: WorkOS.Event.DsyncUserUpdated.Data.State,
            rawAttributes: JSON,
            customAttributes: JSON,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            email: String? = nil,
            firstName: String? = nil,
            lastName: String? = nil,
            name: String? = nil,
            emails: [WorkOS.Event.DsyncUserUpdated.Data.Emails]? = nil,
            jobTitle: String? = nil,
            username: String? = nil,
            role: WorkOS.SlimRole? = nil,
            roles: [WorkOS.SlimRole]? = nil,
            previousAttributes: JSON? = nil
        ) {
            self.id = id
            self.directoryId = directoryId
            self.organizationId = organizationId
            self.idpId = idpId
            self.state = state
            self.rawAttributes = rawAttributes
            self.customAttributes = customAttributes
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
            self.name = name
            self.emails = emails
            self.jobTitle = jobTitle
            self.username = username
            self.role = role
            self.roles = roles
            self.previousAttributes = previousAttributes
            self.object = .directoryUser
        }

        private init(
            object: WorkOS.Event.DsyncUserUpdated.Data.Object,
            id: String,
            directoryId: String,
            organizationId: String,
            idpId: String,
            state: WorkOS.Event.DsyncUserUpdated.Data.State,
            rawAttributes: JSON,
            customAttributes: JSON,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            email: String?,
            firstName: String?,
            lastName: String?,
            name: String?,
            emails: [WorkOS.Event.DsyncUserUpdated.Data.Emails]?,
            jobTitle: String?,
            username: String?,
            role: WorkOS.SlimRole?,
            roles: [WorkOS.SlimRole]?,
            previousAttributes: JSON?
        ) {
            self.object = object
            self.id = id
            self.directoryId = directoryId
            self.organizationId = organizationId
            self.idpId = idpId
            self.state = state
            self.rawAttributes = rawAttributes
            self.customAttributes = customAttributes
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
            self.name = name
            self.emails = emails
            self.jobTitle = jobTitle
            self.username = username
            self.role = role
            self.roles = roles
            self.previousAttributes = previousAttributes
        }
    }
}

extension WorkOS.Event.EmailVerificationCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.EmailVerificationCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.EmailVerificationCreated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.EmailVerificationCreated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emailVerification = "email_verification"
    }
}

extension WorkOS.Event.EmailVerificationCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.EmailVerificationCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case emailVerificationCreated = "email_verification.created"
    }
}

extension WorkOS.Event.EmailVerificationCreated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.EmailVerificationCreated.Data.Object
        public var id: String
        public var userId: String
        public var email: String
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: String,
            userId: String,
            email: String,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.id = id
            self.userId = userId
            self.email = email
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.object = .emailVerification
        }

        private init(
            object: WorkOS.Event.EmailVerificationCreated.Data.Object,
            id: String,
            userId: String,
            email: String,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.object = object
            self.id = id
            self.userId = userId
            self.email = email
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.FeatureFlagsFlagCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.FeatureFlagsFlagCreated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.FeatureFlagsFlagCreated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case featureFlag = "feature_flag"
    }
}

extension WorkOS.Event.FeatureFlagsFlagCreated.Data {
    @Coded(keys: .snake)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var firstName: String?
        public var lastName: String?

        public init(email: String, firstName: String? = nil, lastName: String? = nil) {
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagCreated.Context.Actor.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "dashboard": .dashboard
            case "admin_portal": .adminPortal
            case "system": .system
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .dashboard: "dashboard"
        case .adminPortal: "admin_portal"
        case .system: "system"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagCreated.Context.Actor {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case dashboard
        case adminPortal
        case system
        case other(String)
    }
}

extension WorkOS.Event.FeatureFlagsFlagCreated.Context {
    @Coded(keys: .snake)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var source: WorkOS.Event.FeatureFlagsFlagCreated.Context.Actor.Source
        public var name: String?

        public init(id: String, source: WorkOS.Event.FeatureFlagsFlagCreated.Context.Actor.Source, name: String? = nil) {
            self.id = id
            self.source = source
            self.name = name
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.FeatureFlagsFlagCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case featureFlagsFlagCreated = "feature_flags.flag.created"
    }
}

extension WorkOS.Event.FeatureFlagsFlagCreated {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.FeatureFlagsFlagCreated.Data.Object
        public var id: String
        public var environmentId: String
        public var slug: String
        public var name: String
        public var tags: [String]
        public var enabled: Bool
        public var defaultValue: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var owner: WorkOS.Event.FeatureFlagsFlagCreated.Data.Owner?

        public init(
            id: String,
            environmentId: String,
            slug: String,
            name: String,
            tags: [String],
            enabled: Bool,
            defaultValue: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            owner: WorkOS.Event.FeatureFlagsFlagCreated.Data.Owner? = nil
        ) {
            self.id = id
            self.environmentId = environmentId
            self.slug = slug
            self.name = name
            self.tags = tags
            self.enabled = enabled
            self.defaultValue = defaultValue
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.owner = owner
            self.object = .featureFlag
        }

        private init(
            object: WorkOS.Event.FeatureFlagsFlagCreated.Data.Object,
            id: String,
            environmentId: String,
            slug: String,
            name: String,
            tags: [String],
            enabled: Bool,
            defaultValue: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String?,
            owner: WorkOS.Event.FeatureFlagsFlagCreated.Data.Owner?
        ) {
            self.object = object
            self.id = id
            self.environmentId = environmentId
            self.slug = slug
            self.name = name
            self.tags = tags
            self.enabled = enabled
            self.defaultValue = defaultValue
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.owner = owner
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagCreated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Context: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var actor: WorkOS.Event.FeatureFlagsFlagCreated.Context.Actor

        public init(clientId: String, actor: WorkOS.Event.FeatureFlagsFlagCreated.Context.Actor) {
            self.clientId = clientId
            self.actor = actor
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagDeleted.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.FeatureFlagsFlagDeleted.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.FeatureFlagsFlagDeleted.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.FeatureFlagsFlagDeleted.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case featureFlag = "feature_flag"
    }
}

extension WorkOS.Event.FeatureFlagsFlagDeleted.Data {
    @Coded(keys: .snake)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var firstName: String?
        public var lastName: String?

        public init(email: String, firstName: String? = nil, lastName: String? = nil) {
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagDeleted.Context.Actor.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "dashboard": .dashboard
            case "admin_portal": .adminPortal
            case "system": .system
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .dashboard: "dashboard"
        case .adminPortal: "admin_portal"
        case .system: "system"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagDeleted.Context.Actor {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case dashboard
        case adminPortal
        case system
        case other(String)
    }
}

extension WorkOS.Event.FeatureFlagsFlagDeleted.Context {
    @Coded(keys: .snake)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var source: WorkOS.Event.FeatureFlagsFlagDeleted.Context.Actor.Source
        public var name: String?

        public init(id: String, source: WorkOS.Event.FeatureFlagsFlagDeleted.Context.Actor.Source, name: String? = nil) {
            self.id = id
            self.source = source
            self.name = name
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagDeleted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.FeatureFlagsFlagDeleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case featureFlagsFlagDeleted = "feature_flags.flag.deleted"
    }
}

extension WorkOS.Event.FeatureFlagsFlagDeleted {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.FeatureFlagsFlagDeleted.Data.Object
        public var id: String
        public var environmentId: String
        public var slug: String
        public var name: String
        public var tags: [String]
        public var enabled: Bool
        public var defaultValue: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var owner: WorkOS.Event.FeatureFlagsFlagDeleted.Data.Owner?

        public init(
            id: String,
            environmentId: String,
            slug: String,
            name: String,
            tags: [String],
            enabled: Bool,
            defaultValue: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            owner: WorkOS.Event.FeatureFlagsFlagDeleted.Data.Owner? = nil
        ) {
            self.id = id
            self.environmentId = environmentId
            self.slug = slug
            self.name = name
            self.tags = tags
            self.enabled = enabled
            self.defaultValue = defaultValue
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.owner = owner
            self.object = .featureFlag
        }

        private init(
            object: WorkOS.Event.FeatureFlagsFlagDeleted.Data.Object,
            id: String,
            environmentId: String,
            slug: String,
            name: String,
            tags: [String],
            enabled: Bool,
            defaultValue: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String?,
            owner: WorkOS.Event.FeatureFlagsFlagDeleted.Data.Owner?
        ) {
            self.object = object
            self.id = id
            self.environmentId = environmentId
            self.slug = slug
            self.name = name
            self.tags = tags
            self.enabled = enabled
            self.defaultValue = defaultValue
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.owner = owner
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagDeleted {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Context: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var actor: WorkOS.Event.FeatureFlagsFlagDeleted.Context.Actor

        public init(clientId: String, actor: WorkOS.Event.FeatureFlagsFlagDeleted.Context.Actor) {
            self.clientId = clientId
            self.actor = actor
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagRuleCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.FeatureFlagsFlagRuleCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.FeatureFlagsFlagRuleCreated.Context.Actor.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "dashboard": .dashboard
            case "admin_portal": .adminPortal
            case "system": .system
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .dashboard: "dashboard"
        case .adminPortal: "admin_portal"
        case .system: "system"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagRuleCreated.Context.Actor {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case dashboard
        case adminPortal
        case system
        case other(String)
    }
}

extension WorkOS.Event.FeatureFlagsFlagRuleCreated.Context {
    @Coded(keys: .snake)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var source: WorkOS.Event.FeatureFlagsFlagRuleCreated.Context.Actor.Source
        public var name: String?

        public init(id: String, source: WorkOS.Event.FeatureFlagsFlagRuleCreated.Context.Actor.Source, name: String? = nil) {
            self.id = id
            self.source = source
            self.name = name
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagRuleCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.FeatureFlagsFlagRuleCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case featureFlagsFlagRuleCreated = "feature_flags.flag_rule.created"
    }
}

extension WorkOS.Event.FeatureFlagsFlagRuleCreated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Context: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var actor: WorkOS.Event.FeatureFlagsFlagRuleCreated.Context.Actor?

        public init(clientId: String, actor: WorkOS.Event.FeatureFlagsFlagRuleCreated.Context.Actor? = nil) {
            self.clientId = clientId
            self.actor = actor
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagRuleDeleted.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.FeatureFlagsFlagRuleDeleted.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.FeatureFlagsFlagRuleDeleted.Context.Actor.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "dashboard": .dashboard
            case "admin_portal": .adminPortal
            case "system": .system
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .dashboard: "dashboard"
        case .adminPortal: "admin_portal"
        case .system: "system"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagRuleDeleted.Context.Actor {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case dashboard
        case adminPortal
        case system
        case other(String)
    }
}

extension WorkOS.Event.FeatureFlagsFlagRuleDeleted.Context {
    @Coded(keys: .snake)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var source: WorkOS.Event.FeatureFlagsFlagRuleDeleted.Context.Actor.Source
        public var name: String?

        public init(id: String, source: WorkOS.Event.FeatureFlagsFlagRuleDeleted.Context.Actor.Source, name: String? = nil) {
            self.id = id
            self.source = source
            self.name = name
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagRuleDeleted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.FeatureFlagsFlagRuleDeleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case featureFlagsFlagRuleDeleted = "feature_flags.flag_rule.deleted"
    }
}

extension WorkOS.Event.FeatureFlagsFlagRuleDeleted {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Context: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var actor: WorkOS.Event.FeatureFlagsFlagRuleDeleted.Context.Actor?

        public init(clientId: String, actor: WorkOS.Event.FeatureFlagsFlagRuleDeleted.Context.Actor? = nil) {
            self.clientId = clientId
            self.actor = actor
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagRuleUpdated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.FeatureFlagsFlagRuleUpdated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.FeatureFlagsFlagRuleUpdated.Context.Actor.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "dashboard": .dashboard
            case "admin_portal": .adminPortal
            case "system": .system
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .dashboard: "dashboard"
        case .adminPortal: "admin_portal"
        case .system: "system"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagRuleUpdated.Context.Actor {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case dashboard
        case adminPortal
        case system
        case other(String)
    }
}

extension WorkOS.Event.FeatureFlagsFlagRuleUpdated.Context.PreviousAttributes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var value: Bool?

        public init(value: Bool? = nil) {
            self.value = value
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagRuleUpdated.Context {
    @Coded(keys: .snake)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var source: WorkOS.Event.FeatureFlagsFlagRuleUpdated.Context.Actor.Source
        public var name: String?

        public init(id: String, source: WorkOS.Event.FeatureFlagsFlagRuleUpdated.Context.Actor.Source, name: String? = nil) {
            self.id = id
            self.source = source
            self.name = name
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagRuleUpdated.Context {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviousAttributes: Hashable, Sendable, JSON.Coded {
        public var data: WorkOS.Event.FeatureFlagsFlagRuleUpdated.Context.PreviousAttributes.Data?

        public init(data: WorkOS.Event.FeatureFlagsFlagRuleUpdated.Context.PreviousAttributes.Data? = nil) {
            self.data = data
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagRuleUpdated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.FeatureFlagsFlagRuleUpdated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case featureFlagsFlagRuleUpdated = "feature_flags.flag_rule.updated"
    }
}

extension WorkOS.Event.FeatureFlagsFlagRuleUpdated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Context: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var actor: WorkOS.Event.FeatureFlagsFlagRuleUpdated.Context.Actor?
        public var previousAttributes: WorkOS.Event.FeatureFlagsFlagRuleUpdated.Context.PreviousAttributes?

        public init(
            clientId: String,
            actor: WorkOS.Event.FeatureFlagsFlagRuleUpdated.Context.Actor? = nil,
            previousAttributes: WorkOS.Event.FeatureFlagsFlagRuleUpdated.Context.PreviousAttributes? = nil
        ) {
            self.clientId = clientId
            self.actor = actor
            self.previousAttributes = previousAttributes
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagUpdated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.FeatureFlagsFlagUpdated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.FeatureFlagsFlagUpdated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.FeatureFlagsFlagUpdated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case featureFlag = "feature_flag"
    }
}

extension WorkOS.Event.FeatureFlagsFlagUpdated.Data {
    @Coded(keys: .snake)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var firstName: String?
        public var lastName: String?

        public init(email: String, firstName: String? = nil, lastName: String? = nil) {
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagUpdated.Context.Actor.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "dashboard": .dashboard
            case "admin_portal": .adminPortal
            case "system": .system
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .dashboard: "dashboard"
        case .adminPortal: "admin_portal"
        case .system: "system"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagUpdated.Context.Actor {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case dashboard
        case adminPortal
        case system
        case other(String)
    }
}

extension WorkOS.Event.FeatureFlagsFlagUpdated.Context.PreviousAttributes.Data {
    @Coded(keys: .snake)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var firstName: String?
        public var lastName: String?

        public init(email: String, firstName: String? = nil, lastName: String? = nil) {
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagUpdated.Context.PreviousAttributes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var tags: [String]?
        public var owner: WorkOS.Event.FeatureFlagsFlagUpdated.Context.PreviousAttributes.Data.Owner?
        public var enabled: Bool?
        public var defaultValue: Bool?

        public init(
            name: String? = nil,
            description: String? = nil,
            tags: [String]? = nil,
            owner: WorkOS.Event.FeatureFlagsFlagUpdated.Context.PreviousAttributes.Data.Owner? = nil,
            enabled: Bool? = nil,
            defaultValue: Bool? = nil
        ) {
            self.name = name
            self.description = description
            self.tags = tags
            self.owner = owner
            self.enabled = enabled
            self.defaultValue = defaultValue
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagUpdated.Context {
    @Coded(keys: .snake)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var source: WorkOS.Event.FeatureFlagsFlagUpdated.Context.Actor.Source
        public var name: String?

        public init(id: String, source: WorkOS.Event.FeatureFlagsFlagUpdated.Context.Actor.Source, name: String? = nil) {
            self.id = id
            self.source = source
            self.name = name
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagUpdated.Context {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviousAttributes: Hashable, Sendable, JSON.Coded {
        public var data: WorkOS.Event.FeatureFlagsFlagUpdated.Context.PreviousAttributes.Data?

        public init(data: WorkOS.Event.FeatureFlagsFlagUpdated.Context.PreviousAttributes.Data? = nil) {
            self.data = data
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagUpdated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.FeatureFlagsFlagUpdated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case featureFlagsFlagUpdated = "feature_flags.flag.updated"
    }
}

extension WorkOS.Event.FeatureFlagsFlagUpdated {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.FeatureFlagsFlagUpdated.Data.Object
        public var id: String
        public var environmentId: String
        public var slug: String
        public var name: String
        public var tags: [String]
        public var enabled: Bool
        public var defaultValue: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var owner: WorkOS.Event.FeatureFlagsFlagUpdated.Data.Owner?

        public init(
            id: String,
            environmentId: String,
            slug: String,
            name: String,
            tags: [String],
            enabled: Bool,
            defaultValue: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            owner: WorkOS.Event.FeatureFlagsFlagUpdated.Data.Owner? = nil
        ) {
            self.id = id
            self.environmentId = environmentId
            self.slug = slug
            self.name = name
            self.tags = tags
            self.enabled = enabled
            self.defaultValue = defaultValue
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.owner = owner
            self.object = .featureFlag
        }

        private init(
            object: WorkOS.Event.FeatureFlagsFlagUpdated.Data.Object,
            id: String,
            environmentId: String,
            slug: String,
            name: String,
            tags: [String],
            enabled: Bool,
            defaultValue: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String?,
            owner: WorkOS.Event.FeatureFlagsFlagUpdated.Data.Owner?
        ) {
            self.object = object
            self.id = id
            self.environmentId = environmentId
            self.slug = slug
            self.name = name
            self.tags = tags
            self.enabled = enabled
            self.defaultValue = defaultValue
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.owner = owner
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagUpdated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Context: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var actor: WorkOS.Event.FeatureFlagsFlagUpdated.Context.Actor
        public var previousAttributes: WorkOS.Event.FeatureFlagsFlagUpdated.Context.PreviousAttributes?

        public init(clientId: String, actor: WorkOS.Event.FeatureFlagsFlagUpdated.Context.Actor, previousAttributes: WorkOS.Event.FeatureFlagsFlagUpdated.Context.PreviousAttributes? = nil) {
            self.clientId = clientId
            self.actor = actor
            self.previousAttributes = previousAttributes
        }
    }
}

extension WorkOS.Event.FlagCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.FlagCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.FlagCreated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.FlagCreated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case featureFlag = "feature_flag"
    }
}

extension WorkOS.Event.FlagCreated.Data {
    @Coded(keys: .snake)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var firstName: String?
        public var lastName: String?

        public init(email: String, firstName: String? = nil, lastName: String? = nil) {
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
        }
    }
}

extension WorkOS.Event.FlagCreated.Context.Actor.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "dashboard": .dashboard
            case "admin_portal": .adminPortal
            case "system": .system
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .dashboard: "dashboard"
        case .adminPortal: "admin_portal"
        case .system: "system"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.FlagCreated.Context.Actor {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case dashboard
        case adminPortal
        case system
        case other(String)
    }
}

extension WorkOS.Event.FlagCreated.Context {
    @Coded(keys: .snake)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var source: WorkOS.Event.FlagCreated.Context.Actor.Source
        public var name: String?

        public init(id: String, source: WorkOS.Event.FlagCreated.Context.Actor.Source, name: String? = nil) {
            self.id = id
            self.source = source
            self.name = name
        }
    }
}

extension WorkOS.Event.FlagCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.FlagCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagCreated = "flag.created"
    }
}

extension WorkOS.Event.FlagCreated {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.FlagCreated.Data.Object
        public var id: String
        public var environmentId: String
        public var slug: String
        public var name: String
        public var tags: [String]
        public var enabled: Bool
        public var defaultValue: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var owner: WorkOS.Event.FlagCreated.Data.Owner?

        public init(
            id: String,
            environmentId: String,
            slug: String,
            name: String,
            tags: [String],
            enabled: Bool,
            defaultValue: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            owner: WorkOS.Event.FlagCreated.Data.Owner? = nil
        ) {
            self.id = id
            self.environmentId = environmentId
            self.slug = slug
            self.name = name
            self.tags = tags
            self.enabled = enabled
            self.defaultValue = defaultValue
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.owner = owner
            self.object = .featureFlag
        }

        private init(
            object: WorkOS.Event.FlagCreated.Data.Object,
            id: String,
            environmentId: String,
            slug: String,
            name: String,
            tags: [String],
            enabled: Bool,
            defaultValue: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String?,
            owner: WorkOS.Event.FlagCreated.Data.Owner?
        ) {
            self.object = object
            self.id = id
            self.environmentId = environmentId
            self.slug = slug
            self.name = name
            self.tags = tags
            self.enabled = enabled
            self.defaultValue = defaultValue
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.owner = owner
        }
    }
}

extension WorkOS.Event.FlagCreated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Context: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var actor: WorkOS.Event.FlagCreated.Context.Actor

        public init(clientId: String, actor: WorkOS.Event.FlagCreated.Context.Actor) {
            self.clientId = clientId
            self.actor = actor
        }
    }
}

extension WorkOS.Event.FlagDeleted.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.FlagDeleted.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.FlagDeleted.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.FlagDeleted.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case featureFlag = "feature_flag"
    }
}

extension WorkOS.Event.FlagDeleted.Data {
    @Coded(keys: .snake)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var firstName: String?
        public var lastName: String?

        public init(email: String, firstName: String? = nil, lastName: String? = nil) {
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
        }
    }
}

extension WorkOS.Event.FlagDeleted.Context.Actor.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "dashboard": .dashboard
            case "admin_portal": .adminPortal
            case "system": .system
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .dashboard: "dashboard"
        case .adminPortal: "admin_portal"
        case .system: "system"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.FlagDeleted.Context.Actor {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case dashboard
        case adminPortal
        case system
        case other(String)
    }
}

extension WorkOS.Event.FlagDeleted.Context {
    @Coded(keys: .snake)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var source: WorkOS.Event.FlagDeleted.Context.Actor.Source
        public var name: String?

        public init(id: String, source: WorkOS.Event.FlagDeleted.Context.Actor.Source, name: String? = nil) {
            self.id = id
            self.source = source
            self.name = name
        }
    }
}

extension WorkOS.Event.FlagDeleted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.FlagDeleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagDeleted = "flag.deleted"
    }
}

extension WorkOS.Event.FlagDeleted {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.FlagDeleted.Data.Object
        public var id: String
        public var environmentId: String
        public var slug: String
        public var name: String
        public var tags: [String]
        public var enabled: Bool
        public var defaultValue: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var owner: WorkOS.Event.FlagDeleted.Data.Owner?

        public init(
            id: String,
            environmentId: String,
            slug: String,
            name: String,
            tags: [String],
            enabled: Bool,
            defaultValue: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            owner: WorkOS.Event.FlagDeleted.Data.Owner? = nil
        ) {
            self.id = id
            self.environmentId = environmentId
            self.slug = slug
            self.name = name
            self.tags = tags
            self.enabled = enabled
            self.defaultValue = defaultValue
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.owner = owner
            self.object = .featureFlag
        }

        private init(
            object: WorkOS.Event.FlagDeleted.Data.Object,
            id: String,
            environmentId: String,
            slug: String,
            name: String,
            tags: [String],
            enabled: Bool,
            defaultValue: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String?,
            owner: WorkOS.Event.FlagDeleted.Data.Owner?
        ) {
            self.object = object
            self.id = id
            self.environmentId = environmentId
            self.slug = slug
            self.name = name
            self.tags = tags
            self.enabled = enabled
            self.defaultValue = defaultValue
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.owner = owner
        }
    }
}

extension WorkOS.Event.FlagDeleted {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Context: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var actor: WorkOS.Event.FlagDeleted.Context.Actor

        public init(clientId: String, actor: WorkOS.Event.FlagDeleted.Context.Actor) {
            self.clientId = clientId
            self.actor = actor
        }
    }
}

extension WorkOS.Event.FlagRuleUpdated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.FlagRuleUpdated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.FlagRuleUpdated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.FlagRuleUpdated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case featureFlag = "feature_flag"
    }
}

extension WorkOS.Event.FlagRuleUpdated.Data {
    @Coded(keys: .snake)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var firstName: String?
        public var lastName: String?

        public init(email: String, firstName: String? = nil, lastName: String? = nil) {
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
        }
    }
}

extension WorkOS.Event.FlagRuleUpdated.Context.Actor.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "dashboard": .dashboard
            case "admin_portal": .adminPortal
            case "system": .system
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .dashboard: "dashboard"
        case .adminPortal: "admin_portal"
        case .system: "system"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.FlagRuleUpdated.Context.Actor {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case dashboard
        case adminPortal
        case system
        case other(String)
    }
}

extension WorkOS.Event.FlagRuleUpdated.Context.AccessType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "some": .some
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .some: "some"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.FlagRuleUpdated.Context.ConfiguredTargets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Organizations: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
        }
    }
}

extension WorkOS.Event.FlagRuleUpdated.Context.ConfiguredTargets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Users: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var email: String

        public init(id: String, email: String) {
            self.id = id
            self.email = email
        }
    }
}

extension WorkOS.Event.FlagRuleUpdated.Context.PreviousAttributes.Context.AccessType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "none": .none
            case "some": .some
            case "all": .all
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .none: "none"
        case .some: "some"
        case .all: "all"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.FlagRuleUpdated.Context.PreviousAttributes.Context.ConfiguredTargets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Organizations: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var name: String

        public init(id: String, name: String) {
            self.id = id
            self.name = name
        }
    }
}

extension WorkOS.Event.FlagRuleUpdated.Context.PreviousAttributes.Context.ConfiguredTargets {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Users: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var email: String

        public init(id: String, email: String) {
            self.id = id
            self.email = email
        }
    }
}

extension WorkOS.Event.FlagRuleUpdated.Context.PreviousAttributes.Context {
    public enum AccessType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case some
        case all
        case other(String)
    }
}

extension WorkOS.Event.FlagRuleUpdated.Context.PreviousAttributes.Context {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfiguredTargets: Hashable, Sendable, JSON.Coded {
        public var organizations: [WorkOS.Event.FlagRuleUpdated.Context.PreviousAttributes.Context.ConfiguredTargets.Organizations]
        public var users: [WorkOS.Event.FlagRuleUpdated.Context.PreviousAttributes.Context.ConfiguredTargets.Users]

        public init(
            organizations: [WorkOS.Event.FlagRuleUpdated.Context.PreviousAttributes.Context.ConfiguredTargets.Organizations],
            users: [WorkOS.Event.FlagRuleUpdated.Context.PreviousAttributes.Context.ConfiguredTargets.Users]
        ) {
            self.organizations = organizations
            self.users = users
        }
    }
}

extension WorkOS.Event.FlagRuleUpdated.Context.PreviousAttributes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var enabled: Bool?
        public var defaultValue: Bool?

        public init(enabled: Bool? = nil, defaultValue: Bool? = nil) {
            self.enabled = enabled
            self.defaultValue = defaultValue
        }
    }
}

extension WorkOS.Event.FlagRuleUpdated.Context.PreviousAttributes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Context: Hashable, Sendable, JSON.Coded {
        public var accessType: WorkOS.Event.FlagRuleUpdated.Context.PreviousAttributes.Context.AccessType?
        public var configuredTargets: WorkOS.Event.FlagRuleUpdated.Context.PreviousAttributes.Context.ConfiguredTargets?

        public init(
            accessType: WorkOS.Event.FlagRuleUpdated.Context.PreviousAttributes.Context.AccessType? = nil,
            configuredTargets: WorkOS.Event.FlagRuleUpdated.Context.PreviousAttributes.Context.ConfiguredTargets? = nil
        ) {
            self.accessType = accessType
            self.configuredTargets = configuredTargets
        }
    }
}

extension WorkOS.Event.FlagRuleUpdated.Context {
    @Coded(keys: .snake)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var source: WorkOS.Event.FlagRuleUpdated.Context.Actor.Source
        public var name: String?

        public init(id: String, source: WorkOS.Event.FlagRuleUpdated.Context.Actor.Source, name: String? = nil) {
            self.id = id
            self.source = source
            self.name = name
        }
    }
}

extension WorkOS.Event.FlagRuleUpdated.Context {
    public enum AccessType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case none
        case some
        case all
        case other(String)
    }
}

extension WorkOS.Event.FlagRuleUpdated.Context {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConfiguredTargets: Hashable, Sendable, JSON.Coded {
        public var organizations: [WorkOS.Event.FlagRuleUpdated.Context.ConfiguredTargets.Organizations]
        public var users: [WorkOS.Event.FlagRuleUpdated.Context.ConfiguredTargets.Users]

        public init(organizations: [WorkOS.Event.FlagRuleUpdated.Context.ConfiguredTargets.Organizations], users: [WorkOS.Event.FlagRuleUpdated.Context.ConfiguredTargets.Users]) {
            self.organizations = organizations
            self.users = users
        }
    }
}

extension WorkOS.Event.FlagRuleUpdated.Context {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviousAttributes: Hashable, Sendable, JSON.Coded {
        public var data: WorkOS.Event.FlagRuleUpdated.Context.PreviousAttributes.Data?
        public var context: WorkOS.Event.FlagRuleUpdated.Context.PreviousAttributes.Context?

        public init(data: WorkOS.Event.FlagRuleUpdated.Context.PreviousAttributes.Data? = nil, context: WorkOS.Event.FlagRuleUpdated.Context.PreviousAttributes.Context? = nil) {
            self.data = data
            self.context = context
        }
    }
}

extension WorkOS.Event.FlagRuleUpdated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.FlagRuleUpdated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagRuleUpdated = "flag.rule_updated"
    }
}

extension WorkOS.Event.FlagRuleUpdated {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.FlagRuleUpdated.Data.Object
        public var id: String
        public var environmentId: String
        public var slug: String
        public var name: String
        public var tags: [String]
        public var enabled: Bool
        public var defaultValue: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var owner: WorkOS.Event.FlagRuleUpdated.Data.Owner?

        public init(
            id: String,
            environmentId: String,
            slug: String,
            name: String,
            tags: [String],
            enabled: Bool,
            defaultValue: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            owner: WorkOS.Event.FlagRuleUpdated.Data.Owner? = nil
        ) {
            self.id = id
            self.environmentId = environmentId
            self.slug = slug
            self.name = name
            self.tags = tags
            self.enabled = enabled
            self.defaultValue = defaultValue
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.owner = owner
            self.object = .featureFlag
        }

        private init(
            object: WorkOS.Event.FlagRuleUpdated.Data.Object,
            id: String,
            environmentId: String,
            slug: String,
            name: String,
            tags: [String],
            enabled: Bool,
            defaultValue: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String?,
            owner: WorkOS.Event.FlagRuleUpdated.Data.Owner?
        ) {
            self.object = object
            self.id = id
            self.environmentId = environmentId
            self.slug = slug
            self.name = name
            self.tags = tags
            self.enabled = enabled
            self.defaultValue = defaultValue
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.owner = owner
        }
    }
}

extension WorkOS.Event.FlagRuleUpdated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Context: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var actor: WorkOS.Event.FlagRuleUpdated.Context.Actor
        public var accessType: WorkOS.Event.FlagRuleUpdated.Context.AccessType
        public var configuredTargets: WorkOS.Event.FlagRuleUpdated.Context.ConfiguredTargets
        public var previousAttributes: WorkOS.Event.FlagRuleUpdated.Context.PreviousAttributes

        public init(
            clientId: String,
            actor: WorkOS.Event.FlagRuleUpdated.Context.Actor,
            accessType: WorkOS.Event.FlagRuleUpdated.Context.AccessType,
            configuredTargets: WorkOS.Event.FlagRuleUpdated.Context.ConfiguredTargets,
            previousAttributes: WorkOS.Event.FlagRuleUpdated.Context.PreviousAttributes
        ) {
            self.clientId = clientId
            self.actor = actor
            self.accessType = accessType
            self.configuredTargets = configuredTargets
            self.previousAttributes = previousAttributes
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagTargetCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.FeatureFlagsFlagTargetCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.FeatureFlagsFlagTargetCreated.Context.Actor.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "dashboard": .dashboard
            case "admin_portal": .adminPortal
            case "system": .system
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .dashboard: "dashboard"
        case .adminPortal: "admin_portal"
        case .system: "system"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagTargetCreated.Context.Actor {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case dashboard
        case adminPortal
        case system
        case other(String)
    }
}

extension WorkOS.Event.FeatureFlagsFlagTargetCreated.Context {
    @Coded(keys: .snake)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var source: WorkOS.Event.FeatureFlagsFlagTargetCreated.Context.Actor.Source
        public var name: String?

        public init(id: String, source: WorkOS.Event.FeatureFlagsFlagTargetCreated.Context.Actor.Source, name: String? = nil) {
            self.id = id
            self.source = source
            self.name = name
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagTargetCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.FeatureFlagsFlagTargetCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case featureFlagsFlagTargetCreated = "feature_flags.flag_target.created"
    }
}

extension WorkOS.Event.FeatureFlagsFlagTargetCreated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Context: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var actor: WorkOS.Event.FeatureFlagsFlagTargetCreated.Context.Actor

        public init(clientId: String, actor: WorkOS.Event.FeatureFlagsFlagTargetCreated.Context.Actor) {
            self.clientId = clientId
            self.actor = actor
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagTargetDeleted.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.FeatureFlagsFlagTargetDeleted.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.FeatureFlagsFlagTargetDeleted.Context.Actor.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "dashboard": .dashboard
            case "admin_portal": .adminPortal
            case "system": .system
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .dashboard: "dashboard"
        case .adminPortal: "admin_portal"
        case .system: "system"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagTargetDeleted.Context.Actor {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case dashboard
        case adminPortal
        case system
        case other(String)
    }
}

extension WorkOS.Event.FeatureFlagsFlagTargetDeleted.Context {
    @Coded(keys: .snake)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var source: WorkOS.Event.FeatureFlagsFlagTargetDeleted.Context.Actor.Source
        public var name: String?

        public init(id: String, source: WorkOS.Event.FeatureFlagsFlagTargetDeleted.Context.Actor.Source, name: String? = nil) {
            self.id = id
            self.source = source
            self.name = name
        }
    }
}

extension WorkOS.Event.FeatureFlagsFlagTargetDeleted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.FeatureFlagsFlagTargetDeleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case featureFlagsFlagTargetDeleted = "feature_flags.flag_target.deleted"
    }
}

extension WorkOS.Event.FeatureFlagsFlagTargetDeleted {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Context: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var actor: WorkOS.Event.FeatureFlagsFlagTargetDeleted.Context.Actor

        public init(clientId: String, actor: WorkOS.Event.FeatureFlagsFlagTargetDeleted.Context.Actor) {
            self.clientId = clientId
            self.actor = actor
        }
    }
}

extension WorkOS.Event.FlagUpdated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.FlagUpdated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.FlagUpdated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.FlagUpdated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case featureFlag = "feature_flag"
    }
}

extension WorkOS.Event.FlagUpdated.Data {
    @Coded(keys: .snake)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var firstName: String?
        public var lastName: String?

        public init(email: String, firstName: String? = nil, lastName: String? = nil) {
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
        }
    }
}

extension WorkOS.Event.FlagUpdated.Context.Actor.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "dashboard": .dashboard
            case "admin_portal": .adminPortal
            case "system": .system
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .dashboard: "dashboard"
        case .adminPortal: "admin_portal"
        case .system: "system"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.FlagUpdated.Context.Actor {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case dashboard
        case adminPortal
        case system
        case other(String)
    }
}

extension WorkOS.Event.FlagUpdated.Context.PreviousAttributes.Data {
    @Coded(keys: .snake)
    public struct Owner: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var firstName: String?
        public var lastName: String?

        public init(email: String, firstName: String? = nil, lastName: String? = nil) {
            self.email = email
            self.firstName = firstName
            self.lastName = lastName
        }
    }
}

extension WorkOS.Event.FlagUpdated.Context.PreviousAttributes {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var name: String?
        public var description: String?
        public var tags: [String]?
        public var owner: WorkOS.Event.FlagUpdated.Context.PreviousAttributes.Data.Owner?
        public var enabled: Bool?
        public var defaultValue: Bool?

        public init(
            name: String? = nil,
            description: String? = nil,
            tags: [String]? = nil,
            owner: WorkOS.Event.FlagUpdated.Context.PreviousAttributes.Data.Owner? = nil,
            enabled: Bool? = nil,
            defaultValue: Bool? = nil
        ) {
            self.name = name
            self.description = description
            self.tags = tags
            self.owner = owner
            self.enabled = enabled
            self.defaultValue = defaultValue
        }
    }
}

extension WorkOS.Event.FlagUpdated.Context {
    @Coded(keys: .snake)
    public struct Actor: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var source: WorkOS.Event.FlagUpdated.Context.Actor.Source
        public var name: String?

        public init(id: String, source: WorkOS.Event.FlagUpdated.Context.Actor.Source, name: String? = nil) {
            self.id = id
            self.source = source
            self.name = name
        }
    }
}

extension WorkOS.Event.FlagUpdated.Context {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PreviousAttributes: Hashable, Sendable, JSON.Coded {
        public var data: WorkOS.Event.FlagUpdated.Context.PreviousAttributes.Data?

        public init(data: WorkOS.Event.FlagUpdated.Context.PreviousAttributes.Data? = nil) {
            self.data = data
        }
    }
}

extension WorkOS.Event.FlagUpdated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.FlagUpdated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case flagUpdated = "flag.updated"
    }
}

extension WorkOS.Event.FlagUpdated {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.FlagUpdated.Data.Object
        public var id: String
        public var environmentId: String
        public var slug: String
        public var name: String
        public var tags: [String]
        public var enabled: Bool
        public var defaultValue: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?
        public var owner: WorkOS.Event.FlagUpdated.Data.Owner?

        public init(
            id: String,
            environmentId: String,
            slug: String,
            name: String,
            tags: [String],
            enabled: Bool,
            defaultValue: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil,
            owner: WorkOS.Event.FlagUpdated.Data.Owner? = nil
        ) {
            self.id = id
            self.environmentId = environmentId
            self.slug = slug
            self.name = name
            self.tags = tags
            self.enabled = enabled
            self.defaultValue = defaultValue
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.owner = owner
            self.object = .featureFlag
        }

        private init(
            object: WorkOS.Event.FlagUpdated.Data.Object,
            id: String,
            environmentId: String,
            slug: String,
            name: String,
            tags: [String],
            enabled: Bool,
            defaultValue: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String?,
            owner: WorkOS.Event.FlagUpdated.Data.Owner?
        ) {
            self.object = object
            self.id = id
            self.environmentId = environmentId
            self.slug = slug
            self.name = name
            self.tags = tags
            self.enabled = enabled
            self.defaultValue = defaultValue
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.owner = owner
        }
    }
}

extension WorkOS.Event.FlagUpdated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Context: Hashable, Sendable, JSON.Coded {
        public var clientId: String
        public var actor: WorkOS.Event.FlagUpdated.Context.Actor
        public var previousAttributes: WorkOS.Event.FlagUpdated.Context.PreviousAttributes?

        public init(clientId: String, actor: WorkOS.Event.FlagUpdated.Context.Actor, previousAttributes: WorkOS.Event.FlagUpdated.Context.PreviousAttributes? = nil) {
            self.clientId = clientId
            self.actor = actor
            self.previousAttributes = previousAttributes
        }
    }
}

extension WorkOS.Event.GroupCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.GroupCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.GroupCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.GroupCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupCreated = "group.created"
    }
}

extension WorkOS.Event.GroupDeleted.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.GroupDeleted.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.GroupDeleted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.GroupDeleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupDeleted = "group.deleted"
    }
}

extension WorkOS.Event.GroupMemberAdded.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.GroupMemberAdded.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.GroupMemberAdded {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.GroupMemberAdded {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupMemberAdded = "group.member_added"
    }
}

extension WorkOS.Event.GroupMemberAdded {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var groupId: String
        public var organizationMembershipId: String

        public init(groupId: String, organizationMembershipId: String) {
            self.groupId = groupId
            self.organizationMembershipId = organizationMembershipId
        }
    }
}

extension WorkOS.Event.GroupMemberRemoved.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.GroupMemberRemoved.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.GroupMemberRemoved {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.GroupMemberRemoved {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupMemberRemoved = "group.member_removed"
    }
}

extension WorkOS.Event.GroupMemberRemoved {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var groupId: String
        public var organizationMembershipId: String

        public init(groupId: String, organizationMembershipId: String) {
            self.groupId = groupId
            self.organizationMembershipId = organizationMembershipId
        }
    }
}

extension WorkOS.Event.GroupUpdated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.GroupUpdated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.GroupUpdated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.GroupUpdated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case groupUpdated = "group.updated"
    }
}

extension WorkOS.Event.InvitationAccepted.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.InvitationAccepted.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.InvitationAccepted.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.InvitationAccepted.Data.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "accepted": .accepted
            case "expired": .expired
            case "revoked": .revoked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .accepted: "accepted"
        case .expired: "expired"
        case .revoked: "revoked"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.InvitationAccepted.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invitation
    }
}

extension WorkOS.Event.InvitationAccepted.Data {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case accepted
        case expired
        case revoked
        case other(String)
    }
}

extension WorkOS.Event.InvitationAccepted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.InvitationAccepted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invitationAccepted = "invitation.accepted"
    }
}

extension WorkOS.Event.InvitationAccepted {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.InvitationAccepted.Data.Object
        public var id: String
        public var email: String
        public var state: WorkOS.Event.InvitationAccepted.Data.State
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var acceptedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var organizationId: String?
        public var inviterUserId: String?
        public var acceptedUserId: String?
        public var roleSlug: String?

        public init(
            id: String,
            email: String,
            state: WorkOS.Event.InvitationAccepted.Data.State,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            acceptedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            organizationId: String? = nil,
            inviterUserId: String? = nil,
            acceptedUserId: String? = nil,
            roleSlug: String? = nil
        ) {
            self.id = id
            self.email = email
            self.state = state
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.acceptedAt = acceptedAt
            self.revokedAt = revokedAt
            self.organizationId = organizationId
            self.inviterUserId = inviterUserId
            self.acceptedUserId = acceptedUserId
            self.roleSlug = roleSlug
            self.object = .invitation
        }

        private init(
            object: WorkOS.Event.InvitationAccepted.Data.Object,
            id: String,
            email: String,
            state: WorkOS.Event.InvitationAccepted.Data.State,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            acceptedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            organizationId: String?,
            inviterUserId: String?,
            acceptedUserId: String?,
            roleSlug: String?
        ) {
            self.object = object
            self.id = id
            self.email = email
            self.state = state
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.acceptedAt = acceptedAt
            self.revokedAt = revokedAt
            self.organizationId = organizationId
            self.inviterUserId = inviterUserId
            self.acceptedUserId = acceptedUserId
            self.roleSlug = roleSlug
        }
    }
}

extension WorkOS.Event.InvitationCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.InvitationCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.InvitationCreated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.InvitationCreated.Data.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "accepted": .accepted
            case "expired": .expired
            case "revoked": .revoked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .accepted: "accepted"
        case .expired: "expired"
        case .revoked: "revoked"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.InvitationCreated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invitation
    }
}

extension WorkOS.Event.InvitationCreated.Data {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case accepted
        case expired
        case revoked
        case other(String)
    }
}

extension WorkOS.Event.InvitationCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.InvitationCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invitationCreated = "invitation.created"
    }
}

extension WorkOS.Event.InvitationCreated {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.InvitationCreated.Data.Object
        public var id: String
        public var email: String
        public var state: WorkOS.Event.InvitationCreated.Data.State
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var acceptedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var organizationId: String?
        public var inviterUserId: String?
        public var acceptedUserId: String?
        public var roleSlug: String?

        public init(
            id: String,
            email: String,
            state: WorkOS.Event.InvitationCreated.Data.State,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            acceptedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            organizationId: String? = nil,
            inviterUserId: String? = nil,
            acceptedUserId: String? = nil,
            roleSlug: String? = nil
        ) {
            self.id = id
            self.email = email
            self.state = state
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.acceptedAt = acceptedAt
            self.revokedAt = revokedAt
            self.organizationId = organizationId
            self.inviterUserId = inviterUserId
            self.acceptedUserId = acceptedUserId
            self.roleSlug = roleSlug
            self.object = .invitation
        }

        private init(
            object: WorkOS.Event.InvitationCreated.Data.Object,
            id: String,
            email: String,
            state: WorkOS.Event.InvitationCreated.Data.State,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            acceptedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            organizationId: String?,
            inviterUserId: String?,
            acceptedUserId: String?,
            roleSlug: String?
        ) {
            self.object = object
            self.id = id
            self.email = email
            self.state = state
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.acceptedAt = acceptedAt
            self.revokedAt = revokedAt
            self.organizationId = organizationId
            self.inviterUserId = inviterUserId
            self.acceptedUserId = acceptedUserId
            self.roleSlug = roleSlug
        }
    }
}

extension WorkOS.Event.InvitationResent.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.InvitationResent.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.InvitationResent.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.InvitationResent.Data.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "accepted": .accepted
            case "expired": .expired
            case "revoked": .revoked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .accepted: "accepted"
        case .expired: "expired"
        case .revoked: "revoked"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.InvitationResent.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invitation
    }
}

extension WorkOS.Event.InvitationResent.Data {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case accepted
        case expired
        case revoked
        case other(String)
    }
}

extension WorkOS.Event.InvitationResent {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.InvitationResent {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invitationResent = "invitation.resent"
    }
}

extension WorkOS.Event.InvitationResent {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.InvitationResent.Data.Object
        public var id: String
        public var email: String
        public var state: WorkOS.Event.InvitationResent.Data.State
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var acceptedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var organizationId: String?
        public var inviterUserId: String?
        public var acceptedUserId: String?
        public var roleSlug: String?

        public init(
            id: String,
            email: String,
            state: WorkOS.Event.InvitationResent.Data.State,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            acceptedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            organizationId: String? = nil,
            inviterUserId: String? = nil,
            acceptedUserId: String? = nil,
            roleSlug: String? = nil
        ) {
            self.id = id
            self.email = email
            self.state = state
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.acceptedAt = acceptedAt
            self.revokedAt = revokedAt
            self.organizationId = organizationId
            self.inviterUserId = inviterUserId
            self.acceptedUserId = acceptedUserId
            self.roleSlug = roleSlug
            self.object = .invitation
        }

        private init(
            object: WorkOS.Event.InvitationResent.Data.Object,
            id: String,
            email: String,
            state: WorkOS.Event.InvitationResent.Data.State,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            acceptedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            organizationId: String?,
            inviterUserId: String?,
            acceptedUserId: String?,
            roleSlug: String?
        ) {
            self.object = object
            self.id = id
            self.email = email
            self.state = state
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.acceptedAt = acceptedAt
            self.revokedAt = revokedAt
            self.organizationId = organizationId
            self.inviterUserId = inviterUserId
            self.acceptedUserId = acceptedUserId
            self.roleSlug = roleSlug
        }
    }
}

extension WorkOS.Event.InvitationRevoked.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.InvitationRevoked.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.InvitationRevoked.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.InvitationRevoked.Data.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "pending": .pending
            case "accepted": .accepted
            case "expired": .expired
            case "revoked": .revoked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .pending: "pending"
        case .accepted: "accepted"
        case .expired: "expired"
        case .revoked: "revoked"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.InvitationRevoked.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invitation
    }
}

extension WorkOS.Event.InvitationRevoked.Data {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case pending
        case accepted
        case expired
        case revoked
        case other(String)
    }
}

extension WorkOS.Event.InvitationRevoked {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.InvitationRevoked {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case invitationRevoked = "invitation.revoked"
    }
}

extension WorkOS.Event.InvitationRevoked {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.InvitationRevoked.Data.Object
        public var id: String
        public var email: String
        public var state: WorkOS.Event.InvitationRevoked.Data.State
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var acceptedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var organizationId: String?
        public var inviterUserId: String?
        public var acceptedUserId: String?
        public var roleSlug: String?

        public init(
            id: String,
            email: String,
            state: WorkOS.Event.InvitationRevoked.Data.State,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            acceptedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            organizationId: String? = nil,
            inviterUserId: String? = nil,
            acceptedUserId: String? = nil,
            roleSlug: String? = nil
        ) {
            self.id = id
            self.email = email
            self.state = state
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.acceptedAt = acceptedAt
            self.revokedAt = revokedAt
            self.organizationId = organizationId
            self.inviterUserId = inviterUserId
            self.acceptedUserId = acceptedUserId
            self.roleSlug = roleSlug
            self.object = .invitation
        }

        private init(
            object: WorkOS.Event.InvitationRevoked.Data.Object,
            id: String,
            email: String,
            state: WorkOS.Event.InvitationRevoked.Data.State,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            acceptedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            revokedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?,
            organizationId: String?,
            inviterUserId: String?,
            acceptedUserId: String?,
            roleSlug: String?
        ) {
            self.object = object
            self.id = id
            self.email = email
            self.state = state
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.acceptedAt = acceptedAt
            self.revokedAt = revokedAt
            self.organizationId = organizationId
            self.inviterUserId = inviterUserId
            self.acceptedUserId = acceptedUserId
            self.roleSlug = roleSlug
        }
    }
}

extension WorkOS.Event.IssuerTrustCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.IssuerTrustCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.IssuerTrustCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.IssuerTrustCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case issuerTrustCreated = "issuer_trust.created"
    }
}

extension WorkOS.Event.IssuerTrustDeleted.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.IssuerTrustDeleted.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.IssuerTrustDeleted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.IssuerTrustDeleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case issuerTrustDeleted = "issuer_trust.deleted"
    }
}

extension WorkOS.Event.IssuerTrustUpdated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.IssuerTrustUpdated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.IssuerTrustUpdated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.IssuerTrustUpdated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case issuerTrustUpdated = "issuer_trust.updated"
    }
}

extension WorkOS.Event.MagicAuthCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.MagicAuthCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.MagicAuthCreated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.MagicAuthCreated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case magicAuth = "magic_auth"
    }
}

extension WorkOS.Event.MagicAuthCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.MagicAuthCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case magicAuthCreated = "magic_auth.created"
    }
}

extension WorkOS.Event.MagicAuthCreated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.MagicAuthCreated.Data.Object
        public var id: String
        public var userId: String
        public var email: String
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(
            id: String,
            userId: String,
            email: String,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.id = id
            self.userId = userId
            self.email = email
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.object = .magicAuth
        }

        private init(
            object: WorkOS.Event.MagicAuthCreated.Data.Object,
            id: String,
            userId: String,
            email: String,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.object = object
            self.id = id
            self.userId = userId
            self.email = email
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension WorkOS.Event.OrganizationCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationCreated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationCreated.Data.Domains.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationCreated.Data.Domains.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failed": .failed
            case "legacy_verified": .legacyVerified
            case "pending": .pending
            case "unverified": .unverified
            case "verified": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failed: "failed"
        case .legacyVerified: "legacy_verified"
        case .pending: "pending"
        case .unverified: "unverified"
        case .verified: "verified"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.OrganizationCreated.Data.Domains.VerificationStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dns": .dns
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dns: "dns"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.OrganizationCreated.Data.Domains {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationDomain = "organization_domain"
    }
}

extension WorkOS.Event.OrganizationCreated.Data.Domains {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case legacyVerified
        case pending
        case unverified
        case verified
        case other(String)
    }
}

extension WorkOS.Event.OrganizationCreated.Data.Domains {
    public enum VerificationStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dns
        case manual
        case other(String)
    }
}

extension WorkOS.Event.OrganizationCreated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organization
    }
}

extension WorkOS.Event.OrganizationCreated.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domains: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.OrganizationCreated.Data.Domains.Object
        public var id: String
        public var organizationId: String
        public var domain: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var state: WorkOS.Event.OrganizationCreated.Data.Domains.State?
        public var verificationPrefix: String?
        public var verificationToken: String?
        public var verificationStrategy: WorkOS.Event.OrganizationCreated.Data.Domains.VerificationStrategy?

        public init(
            id: String,
            organizationId: String,
            domain: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: WorkOS.Event.OrganizationCreated.Data.Domains.State? = nil,
            verificationPrefix: String? = nil,
            verificationToken: String? = nil,
            verificationStrategy: WorkOS.Event.OrganizationCreated.Data.Domains.VerificationStrategy? = nil
        ) {
            self.id = id
            self.organizationId = organizationId
            self.domain = domain
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.state = state
            self.verificationPrefix = verificationPrefix
            self.verificationToken = verificationToken
            self.verificationStrategy = verificationStrategy
            self.object = .organizationDomain
        }

        private init(
            object: WorkOS.Event.OrganizationCreated.Data.Domains.Object,
            id: String,
            organizationId: String,
            domain: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: WorkOS.Event.OrganizationCreated.Data.Domains.State?,
            verificationPrefix: String?,
            verificationToken: String?,
            verificationStrategy: WorkOS.Event.OrganizationCreated.Data.Domains.VerificationStrategy?
        ) {
            self.object = object
            self.id = id
            self.organizationId = organizationId
            self.domain = domain
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.state = state
            self.verificationPrefix = verificationPrefix
            self.verificationToken = verificationToken
            self.verificationStrategy = verificationStrategy
        }
    }
}

extension WorkOS.Event.OrganizationCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.OrganizationCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationCreated = "organization.created"
    }
}

extension WorkOS.Event.OrganizationCreated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.OrganizationCreated.Data.Object
        public var id: String
        public var name: String
        public var domains: [WorkOS.Event.OrganizationCreated.Data.Domains]
        public var metadata: [String: String]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var externalId: String?
        public var stripeCustomerId: String?

        public init(
            id: String,
            name: String,
            domains: [WorkOS.Event.OrganizationCreated.Data.Domains],
            metadata: [String: String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            externalId: String? = nil,
            stripeCustomerId: String? = nil
        ) {
            self.id = id
            self.name = name
            self.domains = domains
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.externalId = externalId
            self.stripeCustomerId = stripeCustomerId
            self.object = .organization
        }

        private init(
            object: WorkOS.Event.OrganizationCreated.Data.Object,
            id: String,
            name: String,
            domains: [WorkOS.Event.OrganizationCreated.Data.Domains],
            metadata: [String: String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            externalId: String?,
            stripeCustomerId: String?
        ) {
            self.object = object
            self.id = id
            self.name = name
            self.domains = domains
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.externalId = externalId
            self.stripeCustomerId = stripeCustomerId
        }
    }
}

extension WorkOS.Event.OrganizationDeleted.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationDeleted.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationDeleted.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationDeleted.Data.Domains.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationDeleted.Data.Domains.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failed": .failed
            case "legacy_verified": .legacyVerified
            case "pending": .pending
            case "unverified": .unverified
            case "verified": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failed: "failed"
        case .legacyVerified: "legacy_verified"
        case .pending: "pending"
        case .unverified: "unverified"
        case .verified: "verified"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.OrganizationDeleted.Data.Domains.VerificationStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dns": .dns
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dns: "dns"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.OrganizationDeleted.Data.Domains {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationDomain = "organization_domain"
    }
}

extension WorkOS.Event.OrganizationDeleted.Data.Domains {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case legacyVerified
        case pending
        case unverified
        case verified
        case other(String)
    }
}

extension WorkOS.Event.OrganizationDeleted.Data.Domains {
    public enum VerificationStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dns
        case manual
        case other(String)
    }
}

extension WorkOS.Event.OrganizationDeleted.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organization
    }
}

extension WorkOS.Event.OrganizationDeleted.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domains: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.OrganizationDeleted.Data.Domains.Object
        public var id: String
        public var organizationId: String
        public var domain: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var state: WorkOS.Event.OrganizationDeleted.Data.Domains.State?
        public var verificationPrefix: String?
        public var verificationToken: String?
        public var verificationStrategy: WorkOS.Event.OrganizationDeleted.Data.Domains.VerificationStrategy?

        public init(
            id: String,
            organizationId: String,
            domain: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: WorkOS.Event.OrganizationDeleted.Data.Domains.State? = nil,
            verificationPrefix: String? = nil,
            verificationToken: String? = nil,
            verificationStrategy: WorkOS.Event.OrganizationDeleted.Data.Domains.VerificationStrategy? = nil
        ) {
            self.id = id
            self.organizationId = organizationId
            self.domain = domain
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.state = state
            self.verificationPrefix = verificationPrefix
            self.verificationToken = verificationToken
            self.verificationStrategy = verificationStrategy
            self.object = .organizationDomain
        }

        private init(
            object: WorkOS.Event.OrganizationDeleted.Data.Domains.Object,
            id: String,
            organizationId: String,
            domain: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: WorkOS.Event.OrganizationDeleted.Data.Domains.State?,
            verificationPrefix: String?,
            verificationToken: String?,
            verificationStrategy: WorkOS.Event.OrganizationDeleted.Data.Domains.VerificationStrategy?
        ) {
            self.object = object
            self.id = id
            self.organizationId = organizationId
            self.domain = domain
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.state = state
            self.verificationPrefix = verificationPrefix
            self.verificationToken = verificationToken
            self.verificationStrategy = verificationStrategy
        }
    }
}

extension WorkOS.Event.OrganizationDeleted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.OrganizationDeleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationDeleted = "organization.deleted"
    }
}

extension WorkOS.Event.OrganizationDeleted {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.OrganizationDeleted.Data.Object
        public var id: String
        public var name: String
        public var domains: [WorkOS.Event.OrganizationDeleted.Data.Domains]
        public var metadata: [String: String]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var externalId: String?
        public var stripeCustomerId: String?

        public init(
            id: String,
            name: String,
            domains: [WorkOS.Event.OrganizationDeleted.Data.Domains],
            metadata: [String: String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            externalId: String? = nil,
            stripeCustomerId: String? = nil
        ) {
            self.id = id
            self.name = name
            self.domains = domains
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.externalId = externalId
            self.stripeCustomerId = stripeCustomerId
            self.object = .organization
        }

        private init(
            object: WorkOS.Event.OrganizationDeleted.Data.Object,
            id: String,
            name: String,
            domains: [WorkOS.Event.OrganizationDeleted.Data.Domains],
            metadata: [String: String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            externalId: String?,
            stripeCustomerId: String?
        ) {
            self.object = object
            self.id = id
            self.name = name
            self.domains = domains
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.externalId = externalId
            self.stripeCustomerId = stripeCustomerId
        }
    }
}

extension WorkOS.Event.OrganizationDomainCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationDomainCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationDomainCreated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationDomainCreated.Data.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failed": .failed
            case "legacy_verified": .legacyVerified
            case "pending": .pending
            case "unverified": .unverified
            case "verified": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failed: "failed"
        case .legacyVerified: "legacy_verified"
        case .pending: "pending"
        case .unverified: "unverified"
        case .verified: "verified"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.OrganizationDomainCreated.Data.VerificationStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dns": .dns
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dns: "dns"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.OrganizationDomainCreated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationDomain = "organization_domain"
    }
}

extension WorkOS.Event.OrganizationDomainCreated.Data {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case legacyVerified
        case pending
        case unverified
        case verified
        case other(String)
    }
}

extension WorkOS.Event.OrganizationDomainCreated.Data {
    public enum VerificationStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dns
        case manual
        case other(String)
    }
}

extension WorkOS.Event.OrganizationDomainCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.OrganizationDomainCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationDomainCreated = "organization_domain.created"
    }
}

extension WorkOS.Event.OrganizationDomainCreated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.OrganizationDomainCreated.Data.Object
        public var id: String
        public var organizationId: String
        public var domain: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var state: WorkOS.Event.OrganizationDomainCreated.Data.State?
        public var verificationPrefix: String?
        public var verificationToken: String?
        public var verificationStrategy: WorkOS.Event.OrganizationDomainCreated.Data.VerificationStrategy?

        public init(
            id: String,
            organizationId: String,
            domain: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: WorkOS.Event.OrganizationDomainCreated.Data.State? = nil,
            verificationPrefix: String? = nil,
            verificationToken: String? = nil,
            verificationStrategy: WorkOS.Event.OrganizationDomainCreated.Data.VerificationStrategy? = nil
        ) {
            self.id = id
            self.organizationId = organizationId
            self.domain = domain
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.state = state
            self.verificationPrefix = verificationPrefix
            self.verificationToken = verificationToken
            self.verificationStrategy = verificationStrategy
            self.object = .organizationDomain
        }

        private init(
            object: WorkOS.Event.OrganizationDomainCreated.Data.Object,
            id: String,
            organizationId: String,
            domain: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: WorkOS.Event.OrganizationDomainCreated.Data.State?,
            verificationPrefix: String?,
            verificationToken: String?,
            verificationStrategy: WorkOS.Event.OrganizationDomainCreated.Data.VerificationStrategy?
        ) {
            self.object = object
            self.id = id
            self.organizationId = organizationId
            self.domain = domain
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.state = state
            self.verificationPrefix = verificationPrefix
            self.verificationToken = verificationToken
            self.verificationStrategy = verificationStrategy
        }
    }
}

extension WorkOS.Event.OrganizationDomainDeleted.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationDomainDeleted.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationDomainDeleted.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationDomainDeleted.Data.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failed": .failed
            case "legacy_verified": .legacyVerified
            case "pending": .pending
            case "unverified": .unverified
            case "verified": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failed: "failed"
        case .legacyVerified: "legacy_verified"
        case .pending: "pending"
        case .unverified: "unverified"
        case .verified: "verified"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.OrganizationDomainDeleted.Data.VerificationStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dns": .dns
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dns: "dns"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.OrganizationDomainDeleted.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationDomain = "organization_domain"
    }
}

extension WorkOS.Event.OrganizationDomainDeleted.Data {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case legacyVerified
        case pending
        case unverified
        case verified
        case other(String)
    }
}

extension WorkOS.Event.OrganizationDomainDeleted.Data {
    public enum VerificationStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dns
        case manual
        case other(String)
    }
}

extension WorkOS.Event.OrganizationDomainDeleted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.OrganizationDomainDeleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationDomainDeleted = "organization_domain.deleted"
    }
}

extension WorkOS.Event.OrganizationDomainDeleted {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.OrganizationDomainDeleted.Data.Object
        public var id: String
        public var organizationId: String
        public var domain: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var state: WorkOS.Event.OrganizationDomainDeleted.Data.State?
        public var verificationPrefix: String?
        public var verificationToken: String?
        public var verificationStrategy: WorkOS.Event.OrganizationDomainDeleted.Data.VerificationStrategy?

        public init(
            id: String,
            organizationId: String,
            domain: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: WorkOS.Event.OrganizationDomainDeleted.Data.State? = nil,
            verificationPrefix: String? = nil,
            verificationToken: String? = nil,
            verificationStrategy: WorkOS.Event.OrganizationDomainDeleted.Data.VerificationStrategy? = nil
        ) {
            self.id = id
            self.organizationId = organizationId
            self.domain = domain
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.state = state
            self.verificationPrefix = verificationPrefix
            self.verificationToken = verificationToken
            self.verificationStrategy = verificationStrategy
            self.object = .organizationDomain
        }

        private init(
            object: WorkOS.Event.OrganizationDomainDeleted.Data.Object,
            id: String,
            organizationId: String,
            domain: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: WorkOS.Event.OrganizationDomainDeleted.Data.State?,
            verificationPrefix: String?,
            verificationToken: String?,
            verificationStrategy: WorkOS.Event.OrganizationDomainDeleted.Data.VerificationStrategy?
        ) {
            self.object = object
            self.id = id
            self.organizationId = organizationId
            self.domain = domain
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.state = state
            self.verificationPrefix = verificationPrefix
            self.verificationToken = verificationToken
            self.verificationStrategy = verificationStrategy
        }
    }
}

extension WorkOS.Event.OrganizationDomainUpdated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationDomainUpdated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationDomainUpdated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationDomainUpdated.Data.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failed": .failed
            case "legacy_verified": .legacyVerified
            case "pending": .pending
            case "unverified": .unverified
            case "verified": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failed: "failed"
        case .legacyVerified: "legacy_verified"
        case .pending: "pending"
        case .unverified: "unverified"
        case .verified: "verified"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.OrganizationDomainUpdated.Data.VerificationStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dns": .dns
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dns: "dns"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.OrganizationDomainUpdated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationDomain = "organization_domain"
    }
}

extension WorkOS.Event.OrganizationDomainUpdated.Data {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case legacyVerified
        case pending
        case unverified
        case verified
        case other(String)
    }
}

extension WorkOS.Event.OrganizationDomainUpdated.Data {
    public enum VerificationStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dns
        case manual
        case other(String)
    }
}

extension WorkOS.Event.OrganizationDomainUpdated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.OrganizationDomainUpdated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationDomainUpdated = "organization_domain.updated"
    }
}

extension WorkOS.Event.OrganizationDomainUpdated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.OrganizationDomainUpdated.Data.Object
        public var id: String
        public var organizationId: String
        public var domain: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var state: WorkOS.Event.OrganizationDomainUpdated.Data.State?
        public var verificationPrefix: String?
        public var verificationToken: String?
        public var verificationStrategy: WorkOS.Event.OrganizationDomainUpdated.Data.VerificationStrategy?

        public init(
            id: String,
            organizationId: String,
            domain: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: WorkOS.Event.OrganizationDomainUpdated.Data.State? = nil,
            verificationPrefix: String? = nil,
            verificationToken: String? = nil,
            verificationStrategy: WorkOS.Event.OrganizationDomainUpdated.Data.VerificationStrategy? = nil
        ) {
            self.id = id
            self.organizationId = organizationId
            self.domain = domain
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.state = state
            self.verificationPrefix = verificationPrefix
            self.verificationToken = verificationToken
            self.verificationStrategy = verificationStrategy
            self.object = .organizationDomain
        }

        private init(
            object: WorkOS.Event.OrganizationDomainUpdated.Data.Object,
            id: String,
            organizationId: String,
            domain: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: WorkOS.Event.OrganizationDomainUpdated.Data.State?,
            verificationPrefix: String?,
            verificationToken: String?,
            verificationStrategy: WorkOS.Event.OrganizationDomainUpdated.Data.VerificationStrategy?
        ) {
            self.object = object
            self.id = id
            self.organizationId = organizationId
            self.domain = domain
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.state = state
            self.verificationPrefix = verificationPrefix
            self.verificationToken = verificationToken
            self.verificationStrategy = verificationStrategy
        }
    }
}

extension WorkOS.Event.OrganizationDomainVerificationFailed.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationDomainVerificationFailed.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationDomainVerificationFailed.Data.Reason {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "domain_verification_period_expired": .domainVerificationPeriodExpired
            case "domain_verified_by_other_organization": .domainVerifiedByOtherOrganization
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .domainVerificationPeriodExpired: "domain_verification_period_expired"
        case .domainVerifiedByOtherOrganization: "domain_verified_by_other_organization"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.OrganizationDomainVerificationFailed.Data.OrganizationDomain.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationDomainVerificationFailed.Data.OrganizationDomain.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failed": .failed
            case "legacy_verified": .legacyVerified
            case "pending": .pending
            case "unverified": .unverified
            case "verified": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failed: "failed"
        case .legacyVerified: "legacy_verified"
        case .pending: "pending"
        case .unverified: "unverified"
        case .verified: "verified"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.OrganizationDomainVerificationFailed.Data.OrganizationDomain.VerificationStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dns": .dns
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dns: "dns"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.OrganizationDomainVerificationFailed.Data.OrganizationDomain {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationDomain = "organization_domain"
    }
}

extension WorkOS.Event.OrganizationDomainVerificationFailed.Data.OrganizationDomain {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case legacyVerified
        case pending
        case unverified
        case verified
        case other(String)
    }
}

extension WorkOS.Event.OrganizationDomainVerificationFailed.Data.OrganizationDomain {
    public enum VerificationStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dns
        case manual
        case other(String)
    }
}

extension WorkOS.Event.OrganizationDomainVerificationFailed.Data {
    public enum Reason: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case domainVerificationPeriodExpired
        case domainVerifiedByOtherOrganization
        case other(String)
    }
}

extension WorkOS.Event.OrganizationDomainVerificationFailed.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationDomain: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.OrganizationDomainVerificationFailed.Data.OrganizationDomain.Object
        public var id: String
        public var organizationId: String
        public var domain: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var state: WorkOS.Event.OrganizationDomainVerificationFailed.Data.OrganizationDomain.State?
        public var verificationPrefix: String?
        public var verificationToken: String?
        public var verificationStrategy: WorkOS.Event.OrganizationDomainVerificationFailed.Data.OrganizationDomain.VerificationStrategy?

        public init(
            id: String,
            organizationId: String,
            domain: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: WorkOS.Event.OrganizationDomainVerificationFailed.Data.OrganizationDomain.State? = nil,
            verificationPrefix: String? = nil,
            verificationToken: String? = nil,
            verificationStrategy: WorkOS.Event.OrganizationDomainVerificationFailed.Data.OrganizationDomain.VerificationStrategy? = nil
        ) {
            self.id = id
            self.organizationId = organizationId
            self.domain = domain
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.state = state
            self.verificationPrefix = verificationPrefix
            self.verificationToken = verificationToken
            self.verificationStrategy = verificationStrategy
            self.object = .organizationDomain
        }

        private init(
            object: WorkOS.Event.OrganizationDomainVerificationFailed.Data.OrganizationDomain.Object,
            id: String,
            organizationId: String,
            domain: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: WorkOS.Event.OrganizationDomainVerificationFailed.Data.OrganizationDomain.State?,
            verificationPrefix: String?,
            verificationToken: String?,
            verificationStrategy: WorkOS.Event.OrganizationDomainVerificationFailed.Data.OrganizationDomain.VerificationStrategy?
        ) {
            self.object = object
            self.id = id
            self.organizationId = organizationId
            self.domain = domain
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.state = state
            self.verificationPrefix = verificationPrefix
            self.verificationToken = verificationToken
            self.verificationStrategy = verificationStrategy
        }
    }
}

extension WorkOS.Event.OrganizationDomainVerificationFailed {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.OrganizationDomainVerificationFailed {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationDomainVerificationFailed = "organization_domain.verification_failed"
    }
}

extension WorkOS.Event.OrganizationDomainVerificationFailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var reason: WorkOS.Event.OrganizationDomainVerificationFailed.Data.Reason
        public var organizationDomain: WorkOS.Event.OrganizationDomainVerificationFailed.Data.OrganizationDomain

        public init(reason: WorkOS.Event.OrganizationDomainVerificationFailed.Data.Reason, organizationDomain: WorkOS.Event.OrganizationDomainVerificationFailed.Data.OrganizationDomain) {
            self.reason = reason
            self.organizationDomain = organizationDomain
        }
    }
}

extension WorkOS.Event.OrganizationDomainVerified.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationDomainVerified.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationDomainVerified.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationDomainVerified.Data.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failed": .failed
            case "legacy_verified": .legacyVerified
            case "pending": .pending
            case "unverified": .unverified
            case "verified": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failed: "failed"
        case .legacyVerified: "legacy_verified"
        case .pending: "pending"
        case .unverified: "unverified"
        case .verified: "verified"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.OrganizationDomainVerified.Data.VerificationStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dns": .dns
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dns: "dns"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.OrganizationDomainVerified.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationDomain = "organization_domain"
    }
}

extension WorkOS.Event.OrganizationDomainVerified.Data {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case legacyVerified
        case pending
        case unverified
        case verified
        case other(String)
    }
}

extension WorkOS.Event.OrganizationDomainVerified.Data {
    public enum VerificationStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dns
        case manual
        case other(String)
    }
}

extension WorkOS.Event.OrganizationDomainVerified {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.OrganizationDomainVerified {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationDomainVerified = "organization_domain.verified"
    }
}

extension WorkOS.Event.OrganizationDomainVerified {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.OrganizationDomainVerified.Data.Object
        public var id: String
        public var organizationId: String
        public var domain: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var state: WorkOS.Event.OrganizationDomainVerified.Data.State?
        public var verificationPrefix: String?
        public var verificationToken: String?
        public var verificationStrategy: WorkOS.Event.OrganizationDomainVerified.Data.VerificationStrategy?

        public init(
            id: String,
            organizationId: String,
            domain: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: WorkOS.Event.OrganizationDomainVerified.Data.State? = nil,
            verificationPrefix: String? = nil,
            verificationToken: String? = nil,
            verificationStrategy: WorkOS.Event.OrganizationDomainVerified.Data.VerificationStrategy? = nil
        ) {
            self.id = id
            self.organizationId = organizationId
            self.domain = domain
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.state = state
            self.verificationPrefix = verificationPrefix
            self.verificationToken = verificationToken
            self.verificationStrategy = verificationStrategy
            self.object = .organizationDomain
        }

        private init(
            object: WorkOS.Event.OrganizationDomainVerified.Data.Object,
            id: String,
            organizationId: String,
            domain: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: WorkOS.Event.OrganizationDomainVerified.Data.State?,
            verificationPrefix: String?,
            verificationToken: String?,
            verificationStrategy: WorkOS.Event.OrganizationDomainVerified.Data.VerificationStrategy?
        ) {
            self.object = object
            self.id = id
            self.organizationId = organizationId
            self.domain = domain
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.state = state
            self.verificationPrefix = verificationPrefix
            self.verificationToken = verificationToken
            self.verificationStrategy = verificationStrategy
        }
    }
}

extension WorkOS.Event.OrganizationMembershipCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationMembershipCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationMembershipCreated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationMembershipCreated.Data.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.OrganizationMembershipCreated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationMembership = "organization_membership"
    }
}

extension WorkOS.Event.OrganizationMembershipCreated.Data {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension WorkOS.Event.OrganizationMembershipCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.OrganizationMembershipCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationMembershipCreated = "organization_membership.created"
    }
}

extension WorkOS.Event.OrganizationMembershipCreated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.OrganizationMembershipCreated.Data.Object
        public var id: String
        public var userId: String
        public var organizationId: String
        public var status: WorkOS.Event.OrganizationMembershipCreated.Data.Status
        public var role: WorkOS.SlimRole
        public var customAttributes: JSON
        public var directoryManaged: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var roles: [WorkOS.SlimRole]?

        public init(
            id: String,
            userId: String,
            organizationId: String,
            status: WorkOS.Event.OrganizationMembershipCreated.Data.Status,
            role: WorkOS.SlimRole,
            customAttributes: JSON,
            directoryManaged: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            roles: [WorkOS.SlimRole]? = nil
        ) {
            self.id = id
            self.userId = userId
            self.organizationId = organizationId
            self.status = status
            self.role = role
            self.customAttributes = customAttributes
            self.directoryManaged = directoryManaged
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.roles = roles
            self.object = .organizationMembership
        }

        private init(
            object: WorkOS.Event.OrganizationMembershipCreated.Data.Object,
            id: String,
            userId: String,
            organizationId: String,
            status: WorkOS.Event.OrganizationMembershipCreated.Data.Status,
            role: WorkOS.SlimRole,
            customAttributes: JSON,
            directoryManaged: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            roles: [WorkOS.SlimRole]?
        ) {
            self.object = object
            self.id = id
            self.userId = userId
            self.organizationId = organizationId
            self.status = status
            self.role = role
            self.customAttributes = customAttributes
            self.directoryManaged = directoryManaged
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.roles = roles
        }
    }
}

extension WorkOS.Event.OrganizationMembershipDeleted.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationMembershipDeleted.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationMembershipDeleted.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationMembershipDeleted.Data.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.OrganizationMembershipDeleted.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationMembership = "organization_membership"
    }
}

extension WorkOS.Event.OrganizationMembershipDeleted.Data {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension WorkOS.Event.OrganizationMembershipDeleted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.OrganizationMembershipDeleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationMembershipDeleted = "organization_membership.deleted"
    }
}

extension WorkOS.Event.OrganizationMembershipDeleted {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.OrganizationMembershipDeleted.Data.Object
        public var id: String
        public var userId: String
        public var organizationId: String
        public var status: WorkOS.Event.OrganizationMembershipDeleted.Data.Status
        public var role: WorkOS.SlimRole
        public var customAttributes: JSON
        public var directoryManaged: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var roles: [WorkOS.SlimRole]?

        public init(
            id: String,
            userId: String,
            organizationId: String,
            status: WorkOS.Event.OrganizationMembershipDeleted.Data.Status,
            role: WorkOS.SlimRole,
            customAttributes: JSON,
            directoryManaged: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            roles: [WorkOS.SlimRole]? = nil
        ) {
            self.id = id
            self.userId = userId
            self.organizationId = organizationId
            self.status = status
            self.role = role
            self.customAttributes = customAttributes
            self.directoryManaged = directoryManaged
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.roles = roles
            self.object = .organizationMembership
        }

        private init(
            object: WorkOS.Event.OrganizationMembershipDeleted.Data.Object,
            id: String,
            userId: String,
            organizationId: String,
            status: WorkOS.Event.OrganizationMembershipDeleted.Data.Status,
            role: WorkOS.SlimRole,
            customAttributes: JSON,
            directoryManaged: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            roles: [WorkOS.SlimRole]?
        ) {
            self.object = object
            self.id = id
            self.userId = userId
            self.organizationId = organizationId
            self.status = status
            self.role = role
            self.customAttributes = customAttributes
            self.directoryManaged = directoryManaged
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.roles = roles
        }
    }
}

extension WorkOS.Event.OrganizationMembershipUpdated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationMembershipUpdated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationMembershipUpdated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationMembershipUpdated.Data.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.OrganizationMembershipUpdated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationMembership = "organization_membership"
    }
}

extension WorkOS.Event.OrganizationMembershipUpdated.Data {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension WorkOS.Event.OrganizationMembershipUpdated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.OrganizationMembershipUpdated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationMembershipUpdated = "organization_membership.updated"
    }
}

extension WorkOS.Event.OrganizationMembershipUpdated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.OrganizationMembershipUpdated.Data.Object
        public var id: String
        public var userId: String
        public var organizationId: String
        public var status: WorkOS.Event.OrganizationMembershipUpdated.Data.Status
        public var role: WorkOS.SlimRole
        public var customAttributes: JSON
        public var directoryManaged: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var roles: [WorkOS.SlimRole]?

        public init(
            id: String,
            userId: String,
            organizationId: String,
            status: WorkOS.Event.OrganizationMembershipUpdated.Data.Status,
            role: WorkOS.SlimRole,
            customAttributes: JSON,
            directoryManaged: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            roles: [WorkOS.SlimRole]? = nil
        ) {
            self.id = id
            self.userId = userId
            self.organizationId = organizationId
            self.status = status
            self.role = role
            self.customAttributes = customAttributes
            self.directoryManaged = directoryManaged
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.roles = roles
            self.object = .organizationMembership
        }

        private init(
            object: WorkOS.Event.OrganizationMembershipUpdated.Data.Object,
            id: String,
            userId: String,
            organizationId: String,
            status: WorkOS.Event.OrganizationMembershipUpdated.Data.Status,
            role: WorkOS.SlimRole,
            customAttributes: JSON,
            directoryManaged: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            roles: [WorkOS.SlimRole]?
        ) {
            self.object = object
            self.id = id
            self.userId = userId
            self.organizationId = organizationId
            self.status = status
            self.role = role
            self.customAttributes = customAttributes
            self.directoryManaged = directoryManaged
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.roles = roles
        }
    }
}

extension WorkOS.Event.OrganizationRoleCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationRoleCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationRoleCreated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationRoleCreated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationRole = "organization_role"
    }
}

extension WorkOS.Event.OrganizationRoleCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.OrganizationRoleCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationRoleCreated = "organization_role.created"
    }
}

extension WorkOS.Event.OrganizationRoleCreated {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.OrganizationRoleCreated.Data.Object
        public var organizationId: String
        public var slug: String
        public var name: String
        public var resourceTypeSlug: String
        public var permissions: [String]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(
            organizationId: String,
            slug: String,
            name: String,
            resourceTypeSlug: String,
            permissions: [String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil
        ) {
            self.organizationId = organizationId
            self.slug = slug
            self.name = name
            self.resourceTypeSlug = resourceTypeSlug
            self.permissions = permissions
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.object = .organizationRole
        }

        private init(
            object: WorkOS.Event.OrganizationRoleCreated.Data.Object,
            organizationId: String,
            slug: String,
            name: String,
            resourceTypeSlug: String,
            permissions: [String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String?
        ) {
            self.object = object
            self.organizationId = organizationId
            self.slug = slug
            self.name = name
            self.resourceTypeSlug = resourceTypeSlug
            self.permissions = permissions
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
        }
    }
}

extension WorkOS.Event.OrganizationRoleDeleted.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationRoleDeleted.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationRoleDeleted.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationRoleDeleted.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationRole = "organization_role"
    }
}

extension WorkOS.Event.OrganizationRoleDeleted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.OrganizationRoleDeleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationRoleDeleted = "organization_role.deleted"
    }
}

extension WorkOS.Event.OrganizationRoleDeleted {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.OrganizationRoleDeleted.Data.Object
        public var organizationId: String
        public var slug: String
        public var name: String
        public var resourceTypeSlug: String
        public var permissions: [String]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(
            organizationId: String,
            slug: String,
            name: String,
            resourceTypeSlug: String,
            permissions: [String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil
        ) {
            self.organizationId = organizationId
            self.slug = slug
            self.name = name
            self.resourceTypeSlug = resourceTypeSlug
            self.permissions = permissions
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.object = .organizationRole
        }

        private init(
            object: WorkOS.Event.OrganizationRoleDeleted.Data.Object,
            organizationId: String,
            slug: String,
            name: String,
            resourceTypeSlug: String,
            permissions: [String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String?
        ) {
            self.object = object
            self.organizationId = organizationId
            self.slug = slug
            self.name = name
            self.resourceTypeSlug = resourceTypeSlug
            self.permissions = permissions
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
        }
    }
}

extension WorkOS.Event.OrganizationRoleUpdated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationRoleUpdated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationRoleUpdated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationRoleUpdated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationRole = "organization_role"
    }
}

extension WorkOS.Event.OrganizationRoleUpdated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.OrganizationRoleUpdated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationRoleUpdated = "organization_role.updated"
    }
}

extension WorkOS.Event.OrganizationRoleUpdated {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.OrganizationRoleUpdated.Data.Object
        public var organizationId: String
        public var slug: String
        public var name: String
        public var resourceTypeSlug: String
        public var permissions: [String]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(
            organizationId: String,
            slug: String,
            name: String,
            resourceTypeSlug: String,
            permissions: [String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil
        ) {
            self.organizationId = organizationId
            self.slug = slug
            self.name = name
            self.resourceTypeSlug = resourceTypeSlug
            self.permissions = permissions
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.object = .organizationRole
        }

        private init(
            object: WorkOS.Event.OrganizationRoleUpdated.Data.Object,
            organizationId: String,
            slug: String,
            name: String,
            resourceTypeSlug: String,
            permissions: [String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String?
        ) {
            self.object = object
            self.organizationId = organizationId
            self.slug = slug
            self.name = name
            self.resourceTypeSlug = resourceTypeSlug
            self.permissions = permissions
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
        }
    }
}

extension WorkOS.Event.OrganizationUpdated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationUpdated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationUpdated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationUpdated.Data.Domains.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.OrganizationUpdated.Data.Domains.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "failed": .failed
            case "legacy_verified": .legacyVerified
            case "pending": .pending
            case "unverified": .unverified
            case "verified": .verified
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .failed: "failed"
        case .legacyVerified: "legacy_verified"
        case .pending: "pending"
        case .unverified: "unverified"
        case .verified: "verified"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.OrganizationUpdated.Data.Domains.VerificationStrategy {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "dns": .dns
            case "manual": .manual
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dns: "dns"
        case .manual: "manual"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.OrganizationUpdated.Data.Domains {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationDomain = "organization_domain"
    }
}

extension WorkOS.Event.OrganizationUpdated.Data.Domains {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case failed
        case legacyVerified
        case pending
        case unverified
        case verified
        case other(String)
    }
}

extension WorkOS.Event.OrganizationUpdated.Data.Domains {
    public enum VerificationStrategy: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dns
        case manual
        case other(String)
    }
}

extension WorkOS.Event.OrganizationUpdated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organization
    }
}

extension WorkOS.Event.OrganizationUpdated.Data {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Domains: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.OrganizationUpdated.Data.Domains.Object
        public var id: String
        public var organizationId: String
        public var domain: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var state: WorkOS.Event.OrganizationUpdated.Data.Domains.State?
        public var verificationPrefix: String?
        public var verificationToken: String?
        public var verificationStrategy: WorkOS.Event.OrganizationUpdated.Data.Domains.VerificationStrategy?

        public init(
            id: String,
            organizationId: String,
            domain: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: WorkOS.Event.OrganizationUpdated.Data.Domains.State? = nil,
            verificationPrefix: String? = nil,
            verificationToken: String? = nil,
            verificationStrategy: WorkOS.Event.OrganizationUpdated.Data.Domains.VerificationStrategy? = nil
        ) {
            self.id = id
            self.organizationId = organizationId
            self.domain = domain
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.state = state
            self.verificationPrefix = verificationPrefix
            self.verificationToken = verificationToken
            self.verificationStrategy = verificationStrategy
            self.object = .organizationDomain
        }

        private init(
            object: WorkOS.Event.OrganizationUpdated.Data.Domains.Object,
            id: String,
            organizationId: String,
            domain: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            state: WorkOS.Event.OrganizationUpdated.Data.Domains.State?,
            verificationPrefix: String?,
            verificationToken: String?,
            verificationStrategy: WorkOS.Event.OrganizationUpdated.Data.Domains.VerificationStrategy?
        ) {
            self.object = object
            self.id = id
            self.organizationId = organizationId
            self.domain = domain
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.state = state
            self.verificationPrefix = verificationPrefix
            self.verificationToken = verificationToken
            self.verificationStrategy = verificationStrategy
        }
    }
}

extension WorkOS.Event.OrganizationUpdated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.OrganizationUpdated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationUpdated = "organization.updated"
    }
}

extension WorkOS.Event.OrganizationUpdated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.OrganizationUpdated.Data.Object
        public var id: String
        public var name: String
        public var domains: [WorkOS.Event.OrganizationUpdated.Data.Domains]
        public var metadata: [String: String]
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var externalId: String?
        public var stripeCustomerId: String?

        public init(
            id: String,
            name: String,
            domains: [WorkOS.Event.OrganizationUpdated.Data.Domains],
            metadata: [String: String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            externalId: String? = nil,
            stripeCustomerId: String? = nil
        ) {
            self.id = id
            self.name = name
            self.domains = domains
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.externalId = externalId
            self.stripeCustomerId = stripeCustomerId
            self.object = .organization
        }

        private init(
            object: WorkOS.Event.OrganizationUpdated.Data.Object,
            id: String,
            name: String,
            domains: [WorkOS.Event.OrganizationUpdated.Data.Domains],
            metadata: [String: String],
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            externalId: String?,
            stripeCustomerId: String?
        ) {
            self.object = object
            self.id = id
            self.name = name
            self.domains = domains
            self.metadata = metadata
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.externalId = externalId
            self.stripeCustomerId = stripeCustomerId
        }
    }
}

extension WorkOS.Event.PasswordResetCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.PasswordResetCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.PasswordResetCreated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.PasswordResetCreated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case passwordReset = "password_reset"
    }
}

extension WorkOS.Event.PasswordResetCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.PasswordResetCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case passwordResetCreated = "password_reset.created"
    }
}

extension WorkOS.Event.PasswordResetCreated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.PasswordResetCreated.Data.Object
        public var id: String
        public var userId: String
        public var email: String
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(id: String, userId: String, email: String, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.id = id
            self.userId = userId
            self.email = email
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.object = .passwordReset
        }

        private init(
            object: WorkOS.Event.PasswordResetCreated.Data.Object,
            id: String,
            userId: String,
            email: String,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.object = object
            self.id = id
            self.userId = userId
            self.email = email
            self.expiresAt = expiresAt
            self.createdAt = createdAt
        }
    }
}

extension WorkOS.Event.PasswordResetSucceeded.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.PasswordResetSucceeded.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.PasswordResetSucceeded.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.PasswordResetSucceeded.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case passwordReset = "password_reset"
    }
}

extension WorkOS.Event.PasswordResetSucceeded {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.PasswordResetSucceeded {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case passwordResetSucceeded = "password_reset.succeeded"
    }
}

extension WorkOS.Event.PasswordResetSucceeded {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.PasswordResetSucceeded.Data.Object
        public var id: String
        public var userId: String
        public var email: String
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(id: String, userId: String, email: String, expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.id = id
            self.userId = userId
            self.email = email
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.object = .passwordReset
        }

        private init(
            object: WorkOS.Event.PasswordResetSucceeded.Data.Object,
            id: String,
            userId: String,
            email: String,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.object = object
            self.id = id
            self.userId = userId
            self.email = email
            self.expiresAt = expiresAt
            self.createdAt = createdAt
        }
    }
}

extension WorkOS.Event.PermissionCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.PermissionCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.PermissionCreated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.PermissionCreated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case permission
    }
}

extension WorkOS.Event.PermissionCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.PermissionCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case permissionCreated = "permission.created"
    }
}

extension WorkOS.Event.PermissionCreated {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.PermissionCreated.Data.Object
        public var id: String
        public var slug: String
        public var name: String
        public var system: Bool
        public var resourceTypeSlug: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(
            id: String,
            slug: String,
            name: String,
            system: Bool,
            resourceTypeSlug: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil
        ) {
            self.id = id
            self.slug = slug
            self.name = name
            self.system = system
            self.resourceTypeSlug = resourceTypeSlug
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.object = .permission
        }

        private init(
            object: WorkOS.Event.PermissionCreated.Data.Object,
            id: String,
            slug: String,
            name: String,
            system: Bool,
            resourceTypeSlug: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String?
        ) {
            self.object = object
            self.id = id
            self.slug = slug
            self.name = name
            self.system = system
            self.resourceTypeSlug = resourceTypeSlug
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
        }
    }
}

extension WorkOS.Event.PermissionDeleted.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.PermissionDeleted.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.PermissionDeleted.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.PermissionDeleted.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case permission
    }
}

extension WorkOS.Event.PermissionDeleted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.PermissionDeleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case permissionDeleted = "permission.deleted"
    }
}

extension WorkOS.Event.PermissionDeleted {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.PermissionDeleted.Data.Object
        public var id: String
        public var slug: String
        public var name: String
        public var system: Bool
        public var resourceTypeSlug: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(
            id: String,
            slug: String,
            name: String,
            system: Bool,
            resourceTypeSlug: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil
        ) {
            self.id = id
            self.slug = slug
            self.name = name
            self.system = system
            self.resourceTypeSlug = resourceTypeSlug
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.object = .permission
        }

        private init(
            object: WorkOS.Event.PermissionDeleted.Data.Object,
            id: String,
            slug: String,
            name: String,
            system: Bool,
            resourceTypeSlug: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String?
        ) {
            self.object = object
            self.id = id
            self.slug = slug
            self.name = name
            self.system = system
            self.resourceTypeSlug = resourceTypeSlug
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
        }
    }
}

extension WorkOS.Event.PermissionUpdated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.PermissionUpdated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.PermissionUpdated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.PermissionUpdated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case permission
    }
}

extension WorkOS.Event.PermissionUpdated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.PermissionUpdated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case permissionUpdated = "permission.updated"
    }
}

extension WorkOS.Event.PermissionUpdated {
    @Coded(keys: .snake)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.PermissionUpdated.Data.Object
        public var id: String
        public var slug: String
        public var name: String
        public var system: Bool
        public var resourceTypeSlug: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(
            id: String,
            slug: String,
            name: String,
            system: Bool,
            resourceTypeSlug: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil
        ) {
            self.id = id
            self.slug = slug
            self.name = name
            self.system = system
            self.resourceTypeSlug = resourceTypeSlug
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.object = .permission
        }

        private init(
            object: WorkOS.Event.PermissionUpdated.Data.Object,
            id: String,
            slug: String,
            name: String,
            system: Bool,
            resourceTypeSlug: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String?
        ) {
            self.object = object
            self.id = id
            self.slug = slug
            self.name = name
            self.system = system
            self.resourceTypeSlug = resourceTypeSlug
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
        }
    }
}

extension WorkOS.Event.PipesAccountConnectionAddFailed.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.PipesAccountConnectionAddFailed.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.PipesAccountConnectionAddFailed.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.PipesAccountConnectionAddFailed.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectionFailed = "connection_failed"
    }
}

extension WorkOS.Event.PipesAccountConnectionAddFailed {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.PipesAccountConnectionAddFailed {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pipesAccountConnectionAddFailed = "pipes.account_connection.add_failed"
    }
}

extension WorkOS.Event.PipesAccountConnectionAddFailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.PipesAccountConnectionAddFailed.Data.Object
        public var dataIntegrationId: String
        public var providerSlug: String
        public var errorCode: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var userId: String?
        public var organizationId: String?
        public var accountIdentifier: String?
        public var errorReason: String?
        public var providerError: String?
        public var providerErrorDescription: String?

        public init(
            dataIntegrationId: String,
            providerSlug: String,
            errorCode: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            userId: String? = nil,
            organizationId: String? = nil,
            accountIdentifier: String? = nil,
            errorReason: String? = nil,
            providerError: String? = nil,
            providerErrorDescription: String? = nil
        ) {
            self.dataIntegrationId = dataIntegrationId
            self.providerSlug = providerSlug
            self.errorCode = errorCode
            self.createdAt = createdAt
            self.userId = userId
            self.organizationId = organizationId
            self.accountIdentifier = accountIdentifier
            self.errorReason = errorReason
            self.providerError = providerError
            self.providerErrorDescription = providerErrorDescription
            self.object = .connectionFailed
        }

        private init(
            object: WorkOS.Event.PipesAccountConnectionAddFailed.Data.Object,
            dataIntegrationId: String,
            providerSlug: String,
            errorCode: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            userId: String?,
            organizationId: String?,
            accountIdentifier: String?,
            errorReason: String?,
            providerError: String?,
            providerErrorDescription: String?
        ) {
            self.object = object
            self.dataIntegrationId = dataIntegrationId
            self.providerSlug = providerSlug
            self.errorCode = errorCode
            self.createdAt = createdAt
            self.userId = userId
            self.organizationId = organizationId
            self.accountIdentifier = accountIdentifier
            self.errorReason = errorReason
            self.providerError = providerError
            self.providerErrorDescription = providerErrorDescription
        }
    }
}

extension WorkOS.Event.PipesAccountConnectionConnected.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.PipesAccountConnectionConnected.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.PipesAccountConnectionConnected {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.PipesAccountConnectionConnected {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pipesAccountConnectionConnected = "pipes.account_connection.connected"
    }
}

extension WorkOS.Event.PipesAccountConnectionConnectionFailed.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.PipesAccountConnectionConnectionFailed.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.PipesAccountConnectionConnectionFailed.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.PipesAccountConnectionConnectionFailed.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectionFailed = "connection_failed"
    }
}

extension WorkOS.Event.PipesAccountConnectionConnectionFailed {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.PipesAccountConnectionConnectionFailed {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pipesAccountConnectionConnectionFailed = "pipes.account_connection.connection_failed"
    }
}

extension WorkOS.Event.PipesAccountConnectionConnectionFailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.PipesAccountConnectionConnectionFailed.Data.Object
        public var dataIntegrationId: String
        public var providerSlug: String
        public var errorCode: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var userId: String?
        public var organizationId: String?
        public var accountIdentifier: String?
        public var errorReason: String?
        public var providerError: String?
        public var providerErrorDescription: String?

        public init(
            dataIntegrationId: String,
            providerSlug: String,
            errorCode: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            userId: String? = nil,
            organizationId: String? = nil,
            accountIdentifier: String? = nil,
            errorReason: String? = nil,
            providerError: String? = nil,
            providerErrorDescription: String? = nil
        ) {
            self.dataIntegrationId = dataIntegrationId
            self.providerSlug = providerSlug
            self.errorCode = errorCode
            self.createdAt = createdAt
            self.userId = userId
            self.organizationId = organizationId
            self.accountIdentifier = accountIdentifier
            self.errorReason = errorReason
            self.providerError = providerError
            self.providerErrorDescription = providerErrorDescription
            self.object = .connectionFailed
        }

        private init(
            object: WorkOS.Event.PipesAccountConnectionConnectionFailed.Data.Object,
            dataIntegrationId: String,
            providerSlug: String,
            errorCode: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            userId: String?,
            organizationId: String?,
            accountIdentifier: String?,
            errorReason: String?,
            providerError: String?,
            providerErrorDescription: String?
        ) {
            self.object = object
            self.dataIntegrationId = dataIntegrationId
            self.providerSlug = providerSlug
            self.errorCode = errorCode
            self.createdAt = createdAt
            self.userId = userId
            self.organizationId = organizationId
            self.accountIdentifier = accountIdentifier
            self.errorReason = errorReason
            self.providerError = providerError
            self.providerErrorDescription = providerErrorDescription
        }
    }
}

extension WorkOS.Event.PipesAccountConnectionDisconnected.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.PipesAccountConnectionDisconnected.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.PipesAccountConnectionDisconnected {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.PipesAccountConnectionDisconnected {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pipesAccountConnectionDisconnected = "pipes.account_connection.disconnected"
    }
}

extension WorkOS.Event.PipesAccountConnectionReauthorizationNeeded.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.PipesAccountConnectionReauthorizationNeeded.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.PipesAccountConnectionReauthorizationNeeded {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.PipesAccountConnectionReauthorizationNeeded {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pipesAccountConnectionReauthorizationNeeded = "pipes.account_connection.reauthorization_needed"
    }
}

extension WorkOS.Event.PipesConnectedAccountConnected.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.PipesConnectedAccountConnected.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.PipesConnectedAccountConnected {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.PipesConnectedAccountConnected {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pipesConnectedAccountConnected = "pipes.connected_account.connected"
    }
}

extension WorkOS.Event.PipesConnectedAccountConnectionFailed.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.PipesConnectedAccountConnectionFailed.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.PipesConnectedAccountConnectionFailed.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.PipesConnectedAccountConnectionFailed.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case connectionFailed = "connection_failed"
    }
}

extension WorkOS.Event.PipesConnectedAccountConnectionFailed {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.PipesConnectedAccountConnectionFailed {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pipesConnectedAccountConnectionFailed = "pipes.connected_account.connection_failed"
    }
}

extension WorkOS.Event.PipesConnectedAccountConnectionFailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.PipesConnectedAccountConnectionFailed.Data.Object
        public var dataIntegrationId: String
        public var providerSlug: String
        public var errorCode: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var userId: String?
        public var organizationId: String?
        public var accountIdentifier: String?
        public var errorReason: String?
        public var providerError: String?
        public var providerErrorDescription: String?

        public init(
            dataIntegrationId: String,
            providerSlug: String,
            errorCode: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            userId: String? = nil,
            organizationId: String? = nil,
            accountIdentifier: String? = nil,
            errorReason: String? = nil,
            providerError: String? = nil,
            providerErrorDescription: String? = nil
        ) {
            self.dataIntegrationId = dataIntegrationId
            self.providerSlug = providerSlug
            self.errorCode = errorCode
            self.createdAt = createdAt
            self.userId = userId
            self.organizationId = organizationId
            self.accountIdentifier = accountIdentifier
            self.errorReason = errorReason
            self.providerError = providerError
            self.providerErrorDescription = providerErrorDescription
            self.object = .connectionFailed
        }

        private init(
            object: WorkOS.Event.PipesConnectedAccountConnectionFailed.Data.Object,
            dataIntegrationId: String,
            providerSlug: String,
            errorCode: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            userId: String?,
            organizationId: String?,
            accountIdentifier: String?,
            errorReason: String?,
            providerError: String?,
            providerErrorDescription: String?
        ) {
            self.object = object
            self.dataIntegrationId = dataIntegrationId
            self.providerSlug = providerSlug
            self.errorCode = errorCode
            self.createdAt = createdAt
            self.userId = userId
            self.organizationId = organizationId
            self.accountIdentifier = accountIdentifier
            self.errorReason = errorReason
            self.providerError = providerError
            self.providerErrorDescription = providerErrorDescription
        }
    }
}

extension WorkOS.Event.PipesConnectedAccountDisconnected.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.PipesConnectedAccountDisconnected.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.PipesConnectedAccountDisconnected {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.PipesConnectedAccountDisconnected {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pipesConnectedAccountDisconnected = "pipes.connected_account.disconnected"
    }
}

extension WorkOS.Event.PipesConnectedAccountReauthorizationNeeded.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.PipesConnectedAccountReauthorizationNeeded.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.PipesConnectedAccountReauthorizationNeeded {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.PipesConnectedAccountReauthorizationNeeded {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pipesConnectedAccountReauthorizationNeeded = "pipes.connected_account.reauthorization_needed"
    }
}

extension WorkOS.Event.ProtectedResourceCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ProtectedResourceCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.ProtectedResourceCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.ProtectedResourceCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectedResourceCreated = "protected_resource.created"
    }
}

extension WorkOS.Event.ProtectedResourceDeleted.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ProtectedResourceDeleted.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.ProtectedResourceDeleted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.ProtectedResourceDeleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectedResourceDeleted = "protected_resource.deleted"
    }
}

extension WorkOS.Event.ProtectedResourceUpdated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ProtectedResourceUpdated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.ProtectedResourceUpdated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.ProtectedResourceUpdated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case protectedResourceUpdated = "protected_resource.updated"
    }
}

extension WorkOS.Event.RadarChallengeCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.RadarChallengeCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.RadarChallengeCreated.Data.TypeValue {
    public var description: String { rawValue }
}

extension WorkOS.Event.RadarChallengeCreated.Data {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case email
    }
}

extension WorkOS.Event.RadarChallengeCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.RadarChallengeCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case radarChallengeCreated = "radar.challenge_created"
    }
}

extension WorkOS.Event.RadarChallengeCreated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let type: WorkOS.Event.RadarChallengeCreated.Data.TypeValue
        public var radarChallengeId: String
        public var userId: String
        public var email: String

        public init(radarChallengeId: String, userId: String, email: String) {
            self.radarChallengeId = radarChallengeId
            self.userId = userId
            self.email = email
            self.type = .email
        }

        private init(type: WorkOS.Event.RadarChallengeCreated.Data.TypeValue, radarChallengeId: String, userId: String, email: String) {
            self.type = type
            self.radarChallengeId = radarChallengeId
            self.userId = userId
            self.email = email
        }
    }
}

extension WorkOS.Event.ResourceExportCompleted.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ResourceExportCompleted.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.ResourceExportCompleted.Data.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "users": .users
            case "organizations": .organizations
            case "events": .events
            case "sessions": .sessions
            case "auditLogEvents": .auditLogEvents
            case "connections": .connections
            case "directoryUsers": .directoryUsers
            case "scimLogs": .scimLogs
            case "radarDetections": .radarDetections
            case "teamActivityLogEvents": .teamActivityLogEvents
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .users: "users"
        case .organizations: "organizations"
        case .events: "events"
        case .sessions: "sessions"
        case .auditLogEvents: "auditLogEvents"
        case .connections: "connections"
        case .directoryUsers: "directoryUsers"
        case .scimLogs: "scimLogs"
        case .radarDetections: "radarDetections"
        case .teamActivityLogEvents: "teamActivityLogEvents"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.ResourceExportCompleted.Data {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case users
        case organizations
        case events
        case sessions
        case auditLogEvents
        case connections
        case directoryUsers
        case scimLogs
        case radarDetections
        case teamActivityLogEvents
        case other(String)
    }
}

extension WorkOS.Event.ResourceExportCompleted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.ResourceExportCompleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case resourceExportCompleted = "resource_export.completed"
    }
}

extension WorkOS.Event.ResourceExportCompleted {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var resourceType: WorkOS.Event.ResourceExportCompleted.Data.ResourceType

        public init(id: String, resourceType: WorkOS.Event.ResourceExportCompleted.Data.ResourceType) {
            self.id = id
            self.resourceType = resourceType
        }
    }
}

extension WorkOS.Event.ResourceExportCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ResourceExportCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.ResourceExportCreated.Data.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "users": .users
            case "organizations": .organizations
            case "events": .events
            case "sessions": .sessions
            case "auditLogEvents": .auditLogEvents
            case "connections": .connections
            case "directoryUsers": .directoryUsers
            case "scimLogs": .scimLogs
            case "radarDetections": .radarDetections
            case "teamActivityLogEvents": .teamActivityLogEvents
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .users: "users"
        case .organizations: "organizations"
        case .events: "events"
        case .sessions: "sessions"
        case .auditLogEvents: "auditLogEvents"
        case .connections: "connections"
        case .directoryUsers: "directoryUsers"
        case .scimLogs: "scimLogs"
        case .radarDetections: "radarDetections"
        case .teamActivityLogEvents: "teamActivityLogEvents"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.ResourceExportCreated.Data {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case users
        case organizations
        case events
        case sessions
        case auditLogEvents
        case connections
        case directoryUsers
        case scimLogs
        case radarDetections
        case teamActivityLogEvents
        case other(String)
    }
}

extension WorkOS.Event.ResourceExportCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.ResourceExportCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case resourceExportCreated = "resource_export.created"
    }
}

extension WorkOS.Event.ResourceExportCreated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var resourceType: WorkOS.Event.ResourceExportCreated.Data.ResourceType

        public init(id: String, resourceType: WorkOS.Event.ResourceExportCreated.Data.ResourceType) {
            self.id = id
            self.resourceType = resourceType
        }
    }
}

extension WorkOS.Event.ResourceExportDownloaded.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ResourceExportDownloaded.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.ResourceExportDownloaded.Data.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "users": .users
            case "organizations": .organizations
            case "events": .events
            case "sessions": .sessions
            case "auditLogEvents": .auditLogEvents
            case "connections": .connections
            case "directoryUsers": .directoryUsers
            case "scimLogs": .scimLogs
            case "radarDetections": .radarDetections
            case "teamActivityLogEvents": .teamActivityLogEvents
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .users: "users"
        case .organizations: "organizations"
        case .events: "events"
        case .sessions: "sessions"
        case .auditLogEvents: "auditLogEvents"
        case .connections: "connections"
        case .directoryUsers: "directoryUsers"
        case .scimLogs: "scimLogs"
        case .radarDetections: "radarDetections"
        case .teamActivityLogEvents: "teamActivityLogEvents"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.ResourceExportDownloaded.Data {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case users
        case organizations
        case events
        case sessions
        case auditLogEvents
        case connections
        case directoryUsers
        case scimLogs
        case radarDetections
        case teamActivityLogEvents
        case other(String)
    }
}

extension WorkOS.Event.ResourceExportDownloaded {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.ResourceExportDownloaded {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case resourceExportDownloaded = "resource_export.downloaded"
    }
}

extension WorkOS.Event.ResourceExportDownloaded {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var resourceType: WorkOS.Event.ResourceExportDownloaded.Data.ResourceType

        public init(id: String, resourceType: WorkOS.Event.ResourceExportDownloaded.Data.ResourceType) {
            self.id = id
            self.resourceType = resourceType
        }
    }
}

extension WorkOS.Event.ResourceExportFailed.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.ResourceExportFailed.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.ResourceExportFailed.Data.ResourceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "users": .users
            case "organizations": .organizations
            case "events": .events
            case "sessions": .sessions
            case "auditLogEvents": .auditLogEvents
            case "connections": .connections
            case "directoryUsers": .directoryUsers
            case "scimLogs": .scimLogs
            case "radarDetections": .radarDetections
            case "teamActivityLogEvents": .teamActivityLogEvents
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .users: "users"
        case .organizations: "organizations"
        case .events: "events"
        case .sessions: "sessions"
        case .auditLogEvents: "auditLogEvents"
        case .connections: "connections"
        case .directoryUsers: "directoryUsers"
        case .scimLogs: "scimLogs"
        case .radarDetections: "radarDetections"
        case .teamActivityLogEvents: "teamActivityLogEvents"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.ResourceExportFailed.Data {
    public enum ResourceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case users
        case organizations
        case events
        case sessions
        case auditLogEvents
        case connections
        case directoryUsers
        case scimLogs
        case radarDetections
        case teamActivityLogEvents
        case other(String)
    }
}

extension WorkOS.Event.ResourceExportFailed {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.ResourceExportFailed {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case resourceExportFailed = "resource_export.failed"
    }
}

extension WorkOS.Event.ResourceExportFailed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var id: String
        public var resourceType: WorkOS.Event.ResourceExportFailed.Data.ResourceType

        public init(id: String, resourceType: WorkOS.Event.ResourceExportFailed.Data.ResourceType) {
            self.id = id
            self.resourceType = resourceType
        }
    }
}

extension WorkOS.Event.RoleCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.RoleCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.RoleCreated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.RoleCreated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case role
    }
}

extension WorkOS.Event.RoleCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.RoleCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case roleCreated = "role.created"
    }
}

extension WorkOS.Event.RoleCreated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.RoleCreated.Data.Object
        public var slug: String
        public var resourceTypeSlug: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var permissions: [String]?

        public init(
            slug: String,
            resourceTypeSlug: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            permissions: [String]? = nil
        ) {
            self.slug = slug
            self.resourceTypeSlug = resourceTypeSlug
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.permissions = permissions
            self.object = .role
        }

        private init(
            object: WorkOS.Event.RoleCreated.Data.Object,
            slug: String,
            resourceTypeSlug: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            permissions: [String]?
        ) {
            self.object = object
            self.slug = slug
            self.resourceTypeSlug = resourceTypeSlug
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.permissions = permissions
        }
    }
}

extension WorkOS.Event.RoleDeleted.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.RoleDeleted.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.RoleDeleted.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.RoleDeleted.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case role
    }
}

extension WorkOS.Event.RoleDeleted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.RoleDeleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case roleDeleted = "role.deleted"
    }
}

extension WorkOS.Event.RoleDeleted {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.RoleDeleted.Data.Object
        public var slug: String
        public var resourceTypeSlug: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var permissions: [String]?

        public init(
            slug: String,
            resourceTypeSlug: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            permissions: [String]? = nil
        ) {
            self.slug = slug
            self.resourceTypeSlug = resourceTypeSlug
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.permissions = permissions
            self.object = .role
        }

        private init(
            object: WorkOS.Event.RoleDeleted.Data.Object,
            slug: String,
            resourceTypeSlug: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            permissions: [String]?
        ) {
            self.object = object
            self.slug = slug
            self.resourceTypeSlug = resourceTypeSlug
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.permissions = permissions
        }
    }
}

extension WorkOS.Event.RoleUpdated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.RoleUpdated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.RoleUpdated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.RoleUpdated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case role
    }
}

extension WorkOS.Event.RoleUpdated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.RoleUpdated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case roleUpdated = "role.updated"
    }
}

extension WorkOS.Event.RoleUpdated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.RoleUpdated.Data.Object
        public var slug: String
        public var resourceTypeSlug: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var permissions: [String]?

        public init(
            slug: String,
            resourceTypeSlug: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            permissions: [String]? = nil
        ) {
            self.slug = slug
            self.resourceTypeSlug = resourceTypeSlug
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.permissions = permissions
            self.object = .role
        }

        private init(
            object: WorkOS.Event.RoleUpdated.Data.Object,
            slug: String,
            resourceTypeSlug: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            permissions: [String]?
        ) {
            self.object = object
            self.slug = slug
            self.resourceTypeSlug = resourceTypeSlug
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.permissions = permissions
        }
    }
}

extension WorkOS.Event.SessionCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.SessionCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.SessionCreated.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.SessionCreated.Data.AuthMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cross_app_auth": .crossAppAuth
            case "external_auth": .externalAuth
            case "impersonation": .impersonation
            case "magic_code": .magicCode
            case "migrated_session": .migratedSession
            case "oauth": .oauth
            case "passkey": .passkey
            case "password": .password
            case "sso": .sso
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .crossAppAuth: "cross_app_auth"
        case .externalAuth: "external_auth"
        case .impersonation: "impersonation"
        case .magicCode: "magic_code"
        case .migratedSession: "migrated_session"
        case .oauth: "oauth"
        case .passkey: "passkey"
        case .password: "password"
        case .sso: "sso"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.SessionCreated.Data.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "expired": .expired
            case "revoked": .revoked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .expired: "expired"
        case .revoked: "revoked"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.SessionCreated.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case session
    }
}

extension WorkOS.Event.SessionCreated.Data {
    @Coded(keys: .snake)
    public struct Impersonator: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var reason: String?

        public init(email: String, reason: String? = nil) {
            self.email = email
            self.reason = reason
        }
    }
}

extension WorkOS.Event.SessionCreated.Data {
    public enum AuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case crossAppAuth
        case externalAuth
        case impersonation
        case magicCode
        case migratedSession
        case oauth
        case passkey
        case password
        case sso
        case unknown
        case other(String)
    }
}

extension WorkOS.Event.SessionCreated.Data {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case expired
        case revoked
        case other(String)
    }
}

extension WorkOS.Event.SessionCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.SessionCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sessionCreated = "session.created"
    }
}

extension WorkOS.Event.SessionCreated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.SessionCreated.Data.Object
        public var id: String
        public var userId: String
        public var authMethod: WorkOS.Event.SessionCreated.Data.AuthMethod
        public var status: WorkOS.Event.SessionCreated.Data.Status
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var impersonator: WorkOS.Event.SessionCreated.Data.Impersonator?
        public var ipAddress: String?
        public var organizationId: String?
        public var userAgent: String?
        public var endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            userId: String,
            authMethod: WorkOS.Event.SessionCreated.Data.AuthMethod,
            status: WorkOS.Event.SessionCreated.Data.Status,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            impersonator: WorkOS.Event.SessionCreated.Data.Impersonator? = nil,
            ipAddress: String? = nil,
            organizationId: String? = nil,
            userAgent: String? = nil,
            endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.userId = userId
            self.authMethod = authMethod
            self.status = status
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.impersonator = impersonator
            self.ipAddress = ipAddress
            self.organizationId = organizationId
            self.userAgent = userAgent
            self.endedAt = endedAt
            self.object = .session
        }

        private init(
            object: WorkOS.Event.SessionCreated.Data.Object,
            id: String,
            userId: String,
            authMethod: WorkOS.Event.SessionCreated.Data.AuthMethod,
            status: WorkOS.Event.SessionCreated.Data.Status,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            impersonator: WorkOS.Event.SessionCreated.Data.Impersonator?,
            ipAddress: String?,
            organizationId: String?,
            userAgent: String?,
            endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.object = object
            self.id = id
            self.userId = userId
            self.authMethod = authMethod
            self.status = status
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.impersonator = impersonator
            self.ipAddress = ipAddress
            self.organizationId = organizationId
            self.userAgent = userAgent
            self.endedAt = endedAt
        }
    }
}

extension WorkOS.Event.SessionRevoked.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.SessionRevoked.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.SessionRevoked.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.SessionRevoked.Data.AuthMethod {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "cross_app_auth": .crossAppAuth
            case "external_auth": .externalAuth
            case "impersonation": .impersonation
            case "magic_code": .magicCode
            case "migrated_session": .migratedSession
            case "oauth": .oauth
            case "passkey": .passkey
            case "password": .password
            case "sso": .sso
            case "unknown": .unknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .crossAppAuth: "cross_app_auth"
        case .externalAuth: "external_auth"
        case .impersonation: "impersonation"
        case .magicCode: "magic_code"
        case .migratedSession: "migrated_session"
        case .oauth: "oauth"
        case .passkey: "passkey"
        case .password: "password"
        case .sso: "sso"
        case .unknown: "unknown"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.SessionRevoked.Data.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "expired": .expired
            case "revoked": .revoked
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .expired: "expired"
        case .revoked: "revoked"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.SessionRevoked.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case session
    }
}

extension WorkOS.Event.SessionRevoked.Data {
    @Coded(keys: .snake)
    public struct Impersonator: Hashable, Sendable, JSON.Coded {
        public var email: String
        public var reason: String?

        public init(email: String, reason: String? = nil) {
            self.email = email
            self.reason = reason
        }
    }
}

extension WorkOS.Event.SessionRevoked.Data {
    public enum AuthMethod: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case crossAppAuth
        case externalAuth
        case impersonation
        case magicCode
        case migratedSession
        case oauth
        case passkey
        case password
        case sso
        case unknown
        case other(String)
    }
}

extension WorkOS.Event.SessionRevoked.Data {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case expired
        case revoked
        case other(String)
    }
}

extension WorkOS.Event.SessionRevoked {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.SessionRevoked {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sessionRevoked = "session.revoked"
    }
}

extension WorkOS.Event.SessionRevoked {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.SessionRevoked.Data.Object
        public var id: String
        public var userId: String
        public var authMethod: WorkOS.Event.SessionRevoked.Data.AuthMethod
        public var status: WorkOS.Event.SessionRevoked.Data.Status
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var impersonator: WorkOS.Event.SessionRevoked.Data.Impersonator?
        public var ipAddress: String?
        public var organizationId: String?
        public var userAgent: String?
        public var endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            id: String,
            userId: String,
            authMethod: WorkOS.Event.SessionRevoked.Data.AuthMethod,
            status: WorkOS.Event.SessionRevoked.Data.Status,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            impersonator: WorkOS.Event.SessionRevoked.Data.Impersonator? = nil,
            ipAddress: String? = nil,
            organizationId: String? = nil,
            userAgent: String? = nil,
            endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.id = id
            self.userId = userId
            self.authMethod = authMethod
            self.status = status
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.impersonator = impersonator
            self.ipAddress = ipAddress
            self.organizationId = organizationId
            self.userAgent = userAgent
            self.endedAt = endedAt
            self.object = .session
        }

        private init(
            object: WorkOS.Event.SessionRevoked.Data.Object,
            id: String,
            userId: String,
            authMethod: WorkOS.Event.SessionRevoked.Data.AuthMethod,
            status: WorkOS.Event.SessionRevoked.Data.Status,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            impersonator: WorkOS.Event.SessionRevoked.Data.Impersonator?,
            ipAddress: String?,
            organizationId: String?,
            userAgent: String?,
            endedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        ) {
            self.object = object
            self.id = id
            self.userId = userId
            self.authMethod = authMethod
            self.status = status
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.impersonator = impersonator
            self.ipAddress = ipAddress
            self.organizationId = organizationId
            self.userAgent = userAgent
            self.endedAt = endedAt
        }
    }
}

extension WorkOS.Event.UserCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.UserCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.UserCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.UserCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userCreated = "user.created"
    }
}

extension WorkOS.Event.UserDeleted.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.UserDeleted.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.UserDeleted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.UserDeleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userDeleted = "user.deleted"
    }
}

extension WorkOS.Event.UserUpdated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.UserUpdated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.UserUpdated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.UserUpdated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userUpdated = "user.updated"
    }
}

extension WorkOS.Event.VaultByokKeyDeleted.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.VaultByokKeyDeleted.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.VaultByokKeyDeleted.Data.KeyProvider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AWS_KMS": .awsKms
            case "GCP_KMS": .gcpKms
            case "AZURE_KEY_VAULT": .azureKeyVault
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .awsKms: "AWS_KMS"
        case .gcpKms: "GCP_KMS"
        case .azureKeyVault: "AZURE_KEY_VAULT"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.VaultByokKeyDeleted.Data {
    public enum KeyProvider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awsKms
        case gcpKms
        case azureKeyVault
        case other(String)
    }
}

extension WorkOS.Event.VaultByokKeyDeleted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.VaultByokKeyDeleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vaultByokKeyDeleted = "vault.byok_key.deleted"
    }
}

extension WorkOS.Event.VaultByokKeyDeleted {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var organizationId: String
        public var keyProvider: WorkOS.Event.VaultByokKeyDeleted.Data.KeyProvider

        public init(organizationId: String, keyProvider: WorkOS.Event.VaultByokKeyDeleted.Data.KeyProvider) {
            self.organizationId = organizationId
            self.keyProvider = keyProvider
        }
    }
}

extension WorkOS.Event.VaultByokKeyVerificationCompleted.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.VaultByokKeyVerificationCompleted.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.VaultByokKeyVerificationCompleted.Data.KeyProvider {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "AWS_KMS": .awsKms
            case "GCP_KMS": .gcpKms
            case "AZURE_KEY_VAULT": .azureKeyVault
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .awsKms: "AWS_KMS"
        case .gcpKms: "GCP_KMS"
        case .azureKeyVault: "AZURE_KEY_VAULT"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.VaultByokKeyVerificationCompleted.Data {
    public enum KeyProvider: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case awsKms
        case gcpKms
        case azureKeyVault
        case other(String)
    }
}

extension WorkOS.Event.VaultByokKeyVerificationCompleted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.VaultByokKeyVerificationCompleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vaultByokKeyVerificationCompleted = "vault.byok_key.verification_completed"
    }
}

extension WorkOS.Event.VaultByokKeyVerificationCompleted {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var organizationId: String
        public var keyProvider: WorkOS.Event.VaultByokKeyVerificationCompleted.Data.KeyProvider
        public var verified: Bool

        public init(organizationId: String, keyProvider: WorkOS.Event.VaultByokKeyVerificationCompleted.Data.KeyProvider, verified: Bool) {
            self.organizationId = organizationId
            self.keyProvider = keyProvider
            self.verified = verified
        }
    }
}

extension WorkOS.Event.VaultDataCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.VaultDataCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.VaultDataCreated.Data.ActorSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "dashboard": .dashboard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .dashboard: "dashboard"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.VaultDataCreated.Data {
    public enum ActorSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case dashboard
        case other(String)
    }
}

extension WorkOS.Event.VaultDataCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.VaultDataCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vaultDataCreated = "vault.data.created"
    }
}

extension WorkOS.Event.VaultDataCreated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var actorId: String
        public var actorSource: WorkOS.Event.VaultDataCreated.Data.ActorSource
        public var actorName: String
        public var kvName: String
        public var keyId: String
        public var keyContext: [String: String]

        public init(actorId: String, actorSource: WorkOS.Event.VaultDataCreated.Data.ActorSource, actorName: String, kvName: String, keyId: String, keyContext: [String: String]) {
            self.actorId = actorId
            self.actorSource = actorSource
            self.actorName = actorName
            self.kvName = kvName
            self.keyId = keyId
            self.keyContext = keyContext
        }
    }
}

extension WorkOS.Event.VaultDataDeleted.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.VaultDataDeleted.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.VaultDataDeleted.Data.ActorSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "dashboard": .dashboard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .dashboard: "dashboard"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.VaultDataDeleted.Data {
    public enum ActorSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case dashboard
        case other(String)
    }
}

extension WorkOS.Event.VaultDataDeleted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.VaultDataDeleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vaultDataDeleted = "vault.data.deleted"
    }
}

extension WorkOS.Event.VaultDataDeleted {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var actorId: String
        public var actorSource: WorkOS.Event.VaultDataDeleted.Data.ActorSource
        public var actorName: String
        public var kvName: String

        public init(actorId: String, actorSource: WorkOS.Event.VaultDataDeleted.Data.ActorSource, actorName: String, kvName: String) {
            self.actorId = actorId
            self.actorSource = actorSource
            self.actorName = actorName
            self.kvName = kvName
        }
    }
}

extension WorkOS.Event.VaultDataRead.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.VaultDataRead.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.VaultDataRead.Data.ActorSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "dashboard": .dashboard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .dashboard: "dashboard"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.VaultDataRead.Data {
    public enum ActorSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case dashboard
        case other(String)
    }
}

extension WorkOS.Event.VaultDataRead {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.VaultDataRead {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vaultDataRead = "vault.data.read"
    }
}

extension WorkOS.Event.VaultDataRead {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var actorId: String
        public var actorSource: WorkOS.Event.VaultDataRead.Data.ActorSource
        public var actorName: String
        public var kvName: String
        public var keyId: String

        public init(actorId: String, actorSource: WorkOS.Event.VaultDataRead.Data.ActorSource, actorName: String, kvName: String, keyId: String) {
            self.actorId = actorId
            self.actorSource = actorSource
            self.actorName = actorName
            self.kvName = kvName
            self.keyId = keyId
        }
    }
}

extension WorkOS.Event.VaultDataUpdated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.VaultDataUpdated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.VaultDataUpdated.Data.ActorSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "dashboard": .dashboard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .dashboard: "dashboard"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.VaultDataUpdated.Data {
    public enum ActorSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case dashboard
        case other(String)
    }
}

extension WorkOS.Event.VaultDataUpdated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.VaultDataUpdated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vaultDataUpdated = "vault.data.updated"
    }
}

extension WorkOS.Event.VaultDataUpdated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var actorId: String
        public var actorSource: WorkOS.Event.VaultDataUpdated.Data.ActorSource
        public var actorName: String
        public var kvName: String
        public var keyId: String
        public var keyContext: [String: String]

        public init(actorId: String, actorSource: WorkOS.Event.VaultDataUpdated.Data.ActorSource, actorName: String, kvName: String, keyId: String, keyContext: [String: String]) {
            self.actorId = actorId
            self.actorSource = actorSource
            self.actorName = actorName
            self.kvName = kvName
            self.keyId = keyId
            self.keyContext = keyContext
        }
    }
}

extension WorkOS.Event.VaultDekDecrypted.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.VaultDekDecrypted.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.VaultDekDecrypted.Data.ActorSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "dashboard": .dashboard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .dashboard: "dashboard"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.VaultDekDecrypted.Data {
    public enum ActorSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case dashboard
        case other(String)
    }
}

extension WorkOS.Event.VaultDekDecrypted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.VaultDekDecrypted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vaultDekDecrypted = "vault.dek.decrypted"
    }
}

extension WorkOS.Event.VaultDekDecrypted {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var actorId: String
        public var actorSource: WorkOS.Event.VaultDekDecrypted.Data.ActorSource
        public var actorName: String
        public var keyId: String

        public init(actorId: String, actorSource: WorkOS.Event.VaultDekDecrypted.Data.ActorSource, actorName: String, keyId: String) {
            self.actorId = actorId
            self.actorSource = actorSource
            self.actorName = actorName
            self.keyId = keyId
        }
    }
}

extension WorkOS.Event.VaultDekRead.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.VaultDekRead.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.VaultDekRead.Data.ActorSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "dashboard": .dashboard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .dashboard: "dashboard"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.VaultDekRead.Data {
    public enum ActorSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case dashboard
        case other(String)
    }
}

extension WorkOS.Event.VaultDekRead {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.VaultDekRead {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vaultDekRead = "vault.dek.read"
    }
}

extension WorkOS.Event.VaultDekRead {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var actorId: String
        public var actorSource: WorkOS.Event.VaultDekRead.Data.ActorSource
        public var actorName: String
        public var keyIds: [String]
        public var keyContext: [String: String]

        public init(actorId: String, actorSource: WorkOS.Event.VaultDekRead.Data.ActorSource, actorName: String, keyIds: [String], keyContext: [String: String]) {
            self.actorId = actorId
            self.actorSource = actorSource
            self.actorName = actorName
            self.keyIds = keyIds
            self.keyContext = keyContext
        }
    }
}

extension WorkOS.Event.VaultDekRekeyed.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.VaultDekRekeyed.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.VaultDekRekeyed.Data.ActorSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "dashboard": .dashboard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .dashboard: "dashboard"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.VaultDekRekeyed.Data {
    public enum ActorSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case dashboard
        case other(String)
    }
}

extension WorkOS.Event.VaultDekRekeyed {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.VaultDekRekeyed {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vaultDekRekeyed = "vault.dek.rekeyed"
    }
}

extension WorkOS.Event.VaultDekRekeyed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var actorId: String
        public var actorSource: WorkOS.Event.VaultDekRekeyed.Data.ActorSource
        public var actorName: String
        public var keyIds: [String]
        public var keyContext: [String: String]

        public init(actorId: String, actorSource: WorkOS.Event.VaultDekRekeyed.Data.ActorSource, actorName: String, keyIds: [String], keyContext: [String: String]) {
            self.actorId = actorId
            self.actorSource = actorSource
            self.actorName = actorName
            self.keyIds = keyIds
            self.keyContext = keyContext
        }
    }
}

extension WorkOS.Event.VaultKekCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.VaultKekCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.VaultKekCreated.Data.ActorSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "dashboard": .dashboard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .dashboard: "dashboard"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.VaultKekCreated.Data {
    public enum ActorSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case dashboard
        case other(String)
    }
}

extension WorkOS.Event.VaultKekCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.VaultKekCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vaultKekCreated = "vault.kek.created"
    }
}

extension WorkOS.Event.VaultKekCreated {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var actorId: String
        public var actorSource: WorkOS.Event.VaultKekCreated.Data.ActorSource
        public var actorName: String
        public var keyName: String
        public var keyId: String

        public init(actorId: String, actorSource: WorkOS.Event.VaultKekCreated.Data.ActorSource, actorName: String, keyName: String, keyId: String) {
            self.actorId = actorId
            self.actorSource = actorSource
            self.actorName = actorName
            self.keyName = keyName
            self.keyId = keyId
        }
    }
}

extension WorkOS.Event.VaultKekDeleted.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.VaultKekDeleted.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.VaultKekDeleted.Data.ActorSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "dashboard": .dashboard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .dashboard: "dashboard"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.VaultKekDeleted.Data {
    public enum ActorSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case dashboard
        case other(String)
    }
}

extension WorkOS.Event.VaultKekDeleted {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.VaultKekDeleted {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vaultKekDeleted = "vault.kek.deleted"
    }
}

extension WorkOS.Event.VaultKekDeleted {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var actorId: String
        public var actorSource: WorkOS.Event.VaultKekDeleted.Data.ActorSource
        public var actorName: String
        public var keyName: String
        public var keyId: String

        public init(actorId: String, actorSource: WorkOS.Event.VaultKekDeleted.Data.ActorSource, actorName: String, keyName: String, keyId: String) {
            self.actorId = actorId
            self.actorSource = actorSource
            self.actorName = actorName
            self.keyName = keyName
            self.keyId = keyId
        }
    }
}

extension WorkOS.Event.VaultMetadataRead.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.VaultMetadataRead.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.VaultMetadataRead.Data.ActorSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "dashboard": .dashboard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .dashboard: "dashboard"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.VaultMetadataRead.Data {
    public enum ActorSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case dashboard
        case other(String)
    }
}

extension WorkOS.Event.VaultMetadataRead {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.VaultMetadataRead {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vaultMetadataRead = "vault.metadata.read"
    }
}

extension WorkOS.Event.VaultMetadataRead {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var actorId: String
        public var actorSource: WorkOS.Event.VaultMetadataRead.Data.ActorSource
        public var actorName: String
        public var kvName: String

        public init(actorId: String, actorSource: WorkOS.Event.VaultMetadataRead.Data.ActorSource, actorName: String, kvName: String) {
            self.actorId = actorId
            self.actorSource = actorSource
            self.actorName = actorName
            self.kvName = kvName
        }
    }
}

extension WorkOS.Event.VaultNamesListed.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.VaultNamesListed.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.VaultNamesListed.Data.ActorSource {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "api": .api
            case "dashboard": .dashboard
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .api: "api"
        case .dashboard: "dashboard"
        case .other(let value): value
        }
    }
}

extension WorkOS.Event.VaultNamesListed.Data {
    public enum ActorSource: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case api
        case dashboard
        case other(String)
    }
}

extension WorkOS.Event.VaultNamesListed {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.VaultNamesListed {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case vaultNamesListed = "vault.names.listed"
    }
}

extension WorkOS.Event.VaultNamesListed {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public var actorId: String
        public var actorSource: WorkOS.Event.VaultNamesListed.Data.ActorSource
        public var actorName: String

        public init(actorId: String, actorSource: WorkOS.Event.VaultNamesListed.Data.ActorSource, actorName: String) {
            self.actorId = actorId
            self.actorSource = actorSource
            self.actorName = actorName
        }
    }
}

extension WorkOS.Event.WaitlistUserApproved.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.WaitlistUserApproved.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.WaitlistUserApproved {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.WaitlistUserApproved {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case waitlistUserApproved = "waitlist_user.approved"
    }
}

extension WorkOS.Event.WaitlistUserCreated.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.WaitlistUserCreated.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.WaitlistUserCreated {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.WaitlistUserCreated {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case waitlistUserCreated = "waitlist_user.created"
    }
}

extension WorkOS.Event.WaitlistUserDenied.Object {
    public var description: String { rawValue }
}

extension WorkOS.Event.WaitlistUserDenied.Event {
    public var description: String { rawValue }
}

extension WorkOS.Event.WaitlistUserDenied {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case event
    }
}

extension WorkOS.Event.WaitlistUserDenied {
    public enum Event: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case waitlistUserDenied = "waitlist_user.denied"
    }
}

extension WorkOS.Event {
    public static var coder: WorkOS.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("feature_flags.flag.created") {
                    return .featureFlagsFlagCreated(try WorkOS.Event.FeatureFlagsFlagCreated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("feature_flags.flag.deleted") {
                    return .featureFlagsFlagDeleted(try WorkOS.Event.FeatureFlagsFlagDeleted.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("feature_flags.flag_rule.created") {
                    return .featureFlagsFlagRuleCreated(try WorkOS.Event.FeatureFlagsFlagRuleCreated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("feature_flags.flag_rule.deleted") {
                    return .featureFlagsFlagRuleDeleted(try WorkOS.Event.FeatureFlagsFlagRuleDeleted.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("feature_flags.flag_rule.updated") {
                    return .featureFlagsFlagRuleUpdated(try WorkOS.Event.FeatureFlagsFlagRuleUpdated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("feature_flags.flag.updated") {
                    return .featureFlagsFlagUpdated(try WorkOS.Event.FeatureFlagsFlagUpdated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("flag.created") { return .flagCreated(try WorkOS.Event.FlagCreated.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("flag.deleted") { return .flagDeleted(try WorkOS.Event.FlagDeleted.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("flag.rule_updated") {
                    return .flagRuleUpdated(try WorkOS.Event.FlagRuleUpdated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("feature_flags.flag_target.created") {
                    return .featureFlagsFlagTargetCreated(try WorkOS.Event.FeatureFlagsFlagTargetCreated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("feature_flags.flag_target.deleted") {
                    return .featureFlagsFlagTargetDeleted(try WorkOS.Event.FeatureFlagsFlagTargetDeleted.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("flag.updated") { return .flagUpdated(try WorkOS.Event.FlagUpdated.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("action.authentication.denied") {
                    return .actionAuthenticationDenied(try WorkOS.Event.ActionAuthenticationDenied.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("action.user_registration.denied") {
                    return .actionUserRegistrationDenied(try WorkOS.Event.ActionUserRegistrationDenied.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("agent.blueprint.created") {
                    return .agentBlueprintCreated(try WorkOS.Event.AgentBlueprintCreated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("agent.blueprint.deleted") {
                    return .agentBlueprintDeleted(try WorkOS.Event.AgentBlueprintDeleted.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("agent.blueprint.updated") {
                    return .agentBlueprintUpdated(try WorkOS.Event.AgentBlueprintUpdated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("agent.identity.deleted") {
                    return .agentIdentityDeleted(try WorkOS.Event.AgentIdentityDeleted.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("agent.identity.merged") {
                    return .agentIdentityMerged(try WorkOS.Event.AgentIdentityMerged.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("agent.instance.created") {
                    return .agentInstanceCreated(try WorkOS.Event.AgentInstanceCreated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("agent.instance.deleted") {
                    return .agentInstanceDeleted(try WorkOS.Event.AgentInstanceDeleted.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("agent.instance.session.created") {
                    return .agentInstanceSessionCreated(try WorkOS.Event.AgentInstanceSessionCreated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("agent.instance.session.revoked") {
                    return .agentInstanceSessionRevoked(try WorkOS.Event.AgentInstanceSessionRevoked.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("agent.registration.claim.attempt.created") {
                    return .agentRegistrationClaimAttemptCreated(try WorkOS.Event.AgentRegistrationClaimAttemptCreated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("agent.registration.claim.completed") {
                    return .agentRegistrationClaimCompleted(try WorkOS.Event.AgentRegistrationClaimCompleted.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("agent.registration.created") {
                    return .agentRegistrationCreated(try WorkOS.Event.AgentRegistrationCreated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("agent.registration.credential.issued") {
                    return .agentRegistrationCredentialIssued(try WorkOS.Event.AgentRegistrationCredentialIssued.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("agent.registration.deleted") {
                    return .agentRegistrationDeleted(try WorkOS.Event.AgentRegistrationDeleted.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("agent.registration.expired") {
                    return .agentRegistrationExpired(try WorkOS.Event.AgentRegistrationExpired.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("agent.registration.organization.switched") {
                    return .agentRegistrationOrganizationSwitched(try WorkOS.Event.AgentRegistrationOrganizationSwitched.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("agent.registration.refreshed") {
                    return .agentRegistrationRefreshed(try WorkOS.Event.AgentRegistrationRefreshed.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("agent.registration.revoked") {
                    return .agentRegistrationRevoked(try WorkOS.Event.AgentRegistrationRevoked.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("api_key.created") { return .apiKeyCreated(try WorkOS.Event.ApiKeyCreated.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("api_key.revoked") { return .apiKeyRevoked(try WorkOS.Event.ApiKeyRevoked.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("api_key.updated") { return .apiKeyUpdated(try WorkOS.Event.ApiKeyUpdated.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("application.client_access_denied") {
                    return .applicationClientAccessDenied(try WorkOS.Event.ApplicationClientAccessDenied.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("application.grant.created") {
                    return .applicationGrantCreated(try WorkOS.Event.ApplicationGrantCreated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("application.grant.downscoped") {
                    return .applicationGrantDownscoped(try WorkOS.Event.ApplicationGrantDownscoped.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("application.grant.revoked") {
                    return .applicationGrantRevoked(try WorkOS.Event.ApplicationGrantRevoked.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("application.token_exchange_failed") {
                    return .applicationTokenExchangeFailed(try WorkOS.Event.ApplicationTokenExchangeFailed.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("application.token_exchange_succeeded") {
                    return .applicationTokenExchangeSucceeded(try WorkOS.Event.ApplicationTokenExchangeSucceeded.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("authentication.email_verification_failed") {
                    return .authenticationEmailVerificationFailed(try WorkOS.Event.AuthenticationEmailVerificationFailed.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("authentication.email_verification_succeeded") {
                    return .authenticationEmailVerificationSucceeded(try WorkOS.Event.AuthenticationEmailVerificationSucceeded.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("authentication_factor.created") {
                    return .authenticationFactorCreated(try WorkOS.Event.AuthenticationFactorCreated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("authentication_factor.deleted") {
                    return .authenticationFactorDeleted(try WorkOS.Event.AuthenticationFactorDeleted.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("authentication_factor.verified") {
                    return .authenticationFactorVerified(try WorkOS.Event.AuthenticationFactorVerified.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("authentication.magic_auth_failed") {
                    return .authenticationMagicAuthFailed(try WorkOS.Event.AuthenticationMagicAuthFailed.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("authentication.magic_auth_succeeded") {
                    return .authenticationMagicAuthSucceeded(try WorkOS.Event.AuthenticationMagicAuthSucceeded.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("authentication.mfa_failed") {
                    return .authenticationMfaFailed(try WorkOS.Event.AuthenticationMfaFailed.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("authentication.mfa_succeeded") {
                    return .authenticationMfaSucceeded(try WorkOS.Event.AuthenticationMfaSucceeded.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("authentication.oauth_failed") {
                    return .authenticationOauthFailed(try WorkOS.Event.AuthenticationOauthFailed.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("authentication.oauth_succeeded") {
                    return .authenticationOauthSucceeded(try WorkOS.Event.AuthenticationOauthSucceeded.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("authentication.passkey_failed") {
                    return .authenticationPasskeyFailed(try WorkOS.Event.AuthenticationPasskeyFailed.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("authentication.passkey_succeeded") {
                    return .authenticationPasskeySucceeded(try WorkOS.Event.AuthenticationPasskeySucceeded.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("authentication.password_failed") {
                    return .authenticationPasswordFailed(try WorkOS.Event.AuthenticationPasswordFailed.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("authentication.password_succeeded") {
                    return .authenticationPasswordSucceeded(try WorkOS.Event.AuthenticationPasswordSucceeded.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("authentication.radar_risk_detected") {
                    return .authenticationRadarRiskDetected(try WorkOS.Event.AuthenticationRadarRiskDetected.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("authentication.reauthentication_succeeded") {
                    return .authenticationReauthenticationSucceeded(try WorkOS.Event.AuthenticationReauthenticationSucceeded.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("authentication.sso_failed") {
                    return .authenticationSsoFailed(try WorkOS.Event.AuthenticationSsoFailed.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("authentication.sso_started") {
                    return .authenticationSsoStarted(try WorkOS.Event.AuthenticationSsoStarted.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("authentication.sso_succeeded") {
                    return .authenticationSsoSucceeded(try WorkOS.Event.AuthenticationSsoSucceeded.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("authentication.sso_timed_out") {
                    return .authenticationSsoTimedOut(try WorkOS.Event.AuthenticationSsoTimedOut.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("connection.activated") {
                    return .connectionActivated(try WorkOS.Event.ConnectionActivated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("connection.deactivated") {
                    return .connectionDeactivated(try WorkOS.Event.ConnectionDeactivated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("connection.deleted") {
                    return .connectionDeleted(try WorkOS.Event.ConnectionDeleted.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("connection.saml_certificate_renewal_required") {
                    return .connectionSamlCertificateRenewalRequired(try WorkOS.Event.ConnectionSamlCertificateRenewalRequired.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("connection.saml_certificate_renewed") {
                    return .connectionSamlCertificateRenewed(try WorkOS.Event.ConnectionSamlCertificateRenewed.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("connection.saml_certificate_replaced") {
                    return .connectionSamlCertificateReplaced(try WorkOS.Event.ConnectionSamlCertificateReplaced.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("connection.saml_certificate_retired") {
                    return .connectionSamlCertificateRetired(try WorkOS.Event.ConnectionSamlCertificateRetired.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("dsync.activated") {
                    return .dsyncActivated(try WorkOS.Event.DsyncActivated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("dsync.deleted") { return .dsyncDeleted(try WorkOS.Event.DsyncDeleted.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("dsync.group.created") {
                    return .dsyncGroupCreated(try WorkOS.Event.DsyncGroupCreated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("dsync.group.deleted") {
                    return .dsyncGroupDeleted(try WorkOS.Event.DsyncGroupDeleted.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("dsync.group.updated") {
                    return .dsyncGroupUpdated(try WorkOS.Event.DsyncGroupUpdated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("dsync.token.created") {
                    return .dsyncTokenCreated(try WorkOS.Event.DsyncTokenCreated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("dsync.token.revoked") {
                    return .dsyncTokenRevoked(try WorkOS.Event.DsyncTokenRevoked.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("dsync.group.user_added") {
                    return .dsyncGroupUserAdded(try WorkOS.Event.DsyncGroupUserAdded.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("dsync.user.created") {
                    return .dsyncUserCreated(try WorkOS.Event.DsyncUserCreated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("dsync.user.deleted") {
                    return .dsyncUserDeleted(try WorkOS.Event.DsyncUserDeleted.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("dsync.group.user_removed") {
                    return .dsyncGroupUserRemoved(try WorkOS.Event.DsyncGroupUserRemoved.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("dsync.user.updated") {
                    return .dsyncUserUpdated(try WorkOS.Event.DsyncUserUpdated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("email_verification.created") {
                    return .emailVerificationCreated(try WorkOS.Event.EmailVerificationCreated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("group.created") { return .groupCreated(try WorkOS.Event.GroupCreated.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("group.deleted") { return .groupDeleted(try WorkOS.Event.GroupDeleted.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("group.member_added") {
                    return .groupMemberAdded(try WorkOS.Event.GroupMemberAdded.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("group.member_removed") {
                    return .groupMemberRemoved(try WorkOS.Event.GroupMemberRemoved.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("group.updated") { return .groupUpdated(try WorkOS.Event.GroupUpdated.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("invitation.accepted") {
                    return .invitationAccepted(try WorkOS.Event.InvitationAccepted.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("invitation.created") {
                    return .invitationCreated(try WorkOS.Event.InvitationCreated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("invitation.resent") {
                    return .invitationResent(try WorkOS.Event.InvitationResent.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("invitation.revoked") {
                    return .invitationRevoked(try WorkOS.Event.InvitationRevoked.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("issuer_trust.created") {
                    return .issuerTrustCreated(try WorkOS.Event.IssuerTrustCreated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("issuer_trust.deleted") {
                    return .issuerTrustDeleted(try WorkOS.Event.IssuerTrustDeleted.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("issuer_trust.updated") {
                    return .issuerTrustUpdated(try WorkOS.Event.IssuerTrustUpdated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("magic_auth.created") {
                    return .magicAuthCreated(try WorkOS.Event.MagicAuthCreated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("organization.created") {
                    return .organizationCreated(try WorkOS.Event.OrganizationCreated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("organization.deleted") {
                    return .organizationDeleted(try WorkOS.Event.OrganizationDeleted.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("organization_domain.created") {
                    return .organizationDomainCreated(try WorkOS.Event.OrganizationDomainCreated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("organization_domain.deleted") {
                    return .organizationDomainDeleted(try WorkOS.Event.OrganizationDomainDeleted.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("organization_domain.updated") {
                    return .organizationDomainUpdated(try WorkOS.Event.OrganizationDomainUpdated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("organization_domain.verification_failed") {
                    return .organizationDomainVerificationFailed(try WorkOS.Event.OrganizationDomainVerificationFailed.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("organization_domain.verified") {
                    return .organizationDomainVerified(try WorkOS.Event.OrganizationDomainVerified.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("organization_membership.created") {
                    return .organizationMembershipCreated(try WorkOS.Event.OrganizationMembershipCreated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("organization_membership.deleted") {
                    return .organizationMembershipDeleted(try WorkOS.Event.OrganizationMembershipDeleted.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("organization_membership.updated") {
                    return .organizationMembershipUpdated(try WorkOS.Event.OrganizationMembershipUpdated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("organization_role.created") {
                    return .organizationRoleCreated(try WorkOS.Event.OrganizationRoleCreated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("organization_role.deleted") {
                    return .organizationRoleDeleted(try WorkOS.Event.OrganizationRoleDeleted.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("organization_role.updated") {
                    return .organizationRoleUpdated(try WorkOS.Event.OrganizationRoleUpdated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("organization.updated") {
                    return .organizationUpdated(try WorkOS.Event.OrganizationUpdated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("password_reset.created") {
                    return .passwordResetCreated(try WorkOS.Event.PasswordResetCreated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("password_reset.succeeded") {
                    return .passwordResetSucceeded(try WorkOS.Event.PasswordResetSucceeded.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("permission.created") {
                    return .permissionCreated(try WorkOS.Event.PermissionCreated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("permission.deleted") {
                    return .permissionDeleted(try WorkOS.Event.PermissionDeleted.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("permission.updated") {
                    return .permissionUpdated(try WorkOS.Event.PermissionUpdated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("pipes.account_connection.add_failed") {
                    return .pipesAccountConnectionAddFailed(try WorkOS.Event.PipesAccountConnectionAddFailed.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("pipes.account_connection.connected") {
                    return .pipesAccountConnectionConnected(try WorkOS.Event.PipesAccountConnectionConnected.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("pipes.account_connection.connection_failed") {
                    return .pipesAccountConnectionConnectionFailed(try WorkOS.Event.PipesAccountConnectionConnectionFailed.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("pipes.account_connection.disconnected") {
                    return .pipesAccountConnectionDisconnected(try WorkOS.Event.PipesAccountConnectionDisconnected.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("pipes.account_connection.reauthorization_needed") {
                    return .pipesAccountConnectionReauthorizationNeeded(try WorkOS.Event.PipesAccountConnectionReauthorizationNeeded.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("pipes.connected_account.connected") {
                    return .pipesConnectedAccountConnected(try WorkOS.Event.PipesConnectedAccountConnected.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("pipes.connected_account.connection_failed") {
                    return .pipesConnectedAccountConnectionFailed(try WorkOS.Event.PipesConnectedAccountConnectionFailed.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("pipes.connected_account.disconnected") {
                    return .pipesConnectedAccountDisconnected(try WorkOS.Event.PipesConnectedAccountDisconnected.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("pipes.connected_account.reauthorization_needed") {
                    return .pipesConnectedAccountReauthorizationNeeded(try WorkOS.Event.PipesConnectedAccountReauthorizationNeeded.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("protected_resource.created") {
                    return .protectedResourceCreated(try WorkOS.Event.ProtectedResourceCreated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("protected_resource.deleted") {
                    return .protectedResourceDeleted(try WorkOS.Event.ProtectedResourceDeleted.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("protected_resource.updated") {
                    return .protectedResourceUpdated(try WorkOS.Event.ProtectedResourceUpdated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("radar.challenge_created") {
                    return .radarChallengeCreated(try WorkOS.Event.RadarChallengeCreated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("resource_export.completed") {
                    return .resourceExportCompleted(try WorkOS.Event.ResourceExportCompleted.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("resource_export.created") {
                    return .resourceExportCreated(try WorkOS.Event.ResourceExportCreated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("resource_export.downloaded") {
                    return .resourceExportDownloaded(try WorkOS.Event.ResourceExportDownloaded.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("resource_export.failed") {
                    return .resourceExportFailed(try WorkOS.Event.ResourceExportFailed.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("role.created") { return .roleCreated(try WorkOS.Event.RoleCreated.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("role.deleted") { return .roleDeleted(try WorkOS.Event.RoleDeleted.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("role.updated") { return .roleUpdated(try WorkOS.Event.RoleUpdated.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("session.created") {
                    return .sessionCreated(try WorkOS.Event.SessionCreated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("session.revoked") {
                    return .sessionRevoked(try WorkOS.Event.SessionRevoked.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("user.created") { return .userCreated(try WorkOS.Event.UserCreated.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("user.deleted") { return .userDeleted(try WorkOS.Event.UserDeleted.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("user.updated") { return .userUpdated(try WorkOS.Event.UserUpdated.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("vault.byok_key.deleted") {
                    return .vaultByokKeyDeleted(try WorkOS.Event.VaultByokKeyDeleted.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("vault.byok_key.verification_completed") {
                    return .vaultByokKeyVerificationCompleted(try WorkOS.Event.VaultByokKeyVerificationCompleted.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("vault.data.created") {
                    return .vaultDataCreated(try WorkOS.Event.VaultDataCreated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("vault.data.deleted") {
                    return .vaultDataDeleted(try WorkOS.Event.VaultDataDeleted.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("vault.data.read") { return .vaultDataRead(try WorkOS.Event.VaultDataRead.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("vault.data.updated") {
                    return .vaultDataUpdated(try WorkOS.Event.VaultDataUpdated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("vault.dek.decrypted") {
                    return .vaultDekDecrypted(try WorkOS.Event.VaultDekDecrypted.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("vault.dek.read") { return .vaultDekRead(try WorkOS.Event.VaultDekRead.coder.parse(json: json)) }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("vault.dek.rekeyed") {
                    return .vaultDekRekeyed(try WorkOS.Event.VaultDekRekeyed.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("vault.kek.created") {
                    return .vaultKekCreated(try WorkOS.Event.VaultKekCreated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("vault.kek.deleted") {
                    return .vaultKekDeleted(try WorkOS.Event.VaultKekDeleted.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("vault.metadata.read") {
                    return .vaultMetadataRead(try WorkOS.Event.VaultMetadataRead.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("vault.names.listed") {
                    return .vaultNamesListed(try WorkOS.Event.VaultNamesListed.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("waitlist_user.approved") {
                    return .waitlistUserApproved(try WorkOS.Event.WaitlistUserApproved.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("waitlist_user.created") {
                    return .waitlistUserCreated(try WorkOS.Event.WaitlistUserCreated.coder.parse(json: json))
                }
                if json.isObject && json["object"] == .string("event") && json["event"] == .string("waitlist_user.denied") {
                    return .waitlistUserDenied(try WorkOS.Event.WaitlistUserDenied.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                if case .other(let value) = value { return value }
                switch value {
                case .actionAuthenticationDenied(let value): return try WorkOS.Event.ActionAuthenticationDenied.coder.json(value)
                case .actionUserRegistrationDenied(let value): return try WorkOS.Event.ActionUserRegistrationDenied.coder.json(value)
                case .agentBlueprintCreated(let value): return try WorkOS.Event.AgentBlueprintCreated.coder.json(value)
                case .agentBlueprintDeleted(let value): return try WorkOS.Event.AgentBlueprintDeleted.coder.json(value)
                case .agentBlueprintUpdated(let value): return try WorkOS.Event.AgentBlueprintUpdated.coder.json(value)
                case .agentIdentityDeleted(let value): return try WorkOS.Event.AgentIdentityDeleted.coder.json(value)
                case .agentIdentityMerged(let value): return try WorkOS.Event.AgentIdentityMerged.coder.json(value)
                case .agentInstanceCreated(let value): return try WorkOS.Event.AgentInstanceCreated.coder.json(value)
                case .agentInstanceDeleted(let value): return try WorkOS.Event.AgentInstanceDeleted.coder.json(value)
                case .agentInstanceSessionCreated(let value): return try WorkOS.Event.AgentInstanceSessionCreated.coder.json(value)
                case .agentInstanceSessionRevoked(let value): return try WorkOS.Event.AgentInstanceSessionRevoked.coder.json(value)
                case .agentRegistrationClaimAttemptCreated(let value): return try WorkOS.Event.AgentRegistrationClaimAttemptCreated.coder.json(value)
                case .agentRegistrationClaimCompleted(let value): return try WorkOS.Event.AgentRegistrationClaimCompleted.coder.json(value)
                case .agentRegistrationCreated(let value): return try WorkOS.Event.AgentRegistrationCreated.coder.json(value)
                case .agentRegistrationCredentialIssued(let value): return try WorkOS.Event.AgentRegistrationCredentialIssued.coder.json(value)
                case .agentRegistrationDeleted(let value): return try WorkOS.Event.AgentRegistrationDeleted.coder.json(value)
                case .agentRegistrationExpired(let value): return try WorkOS.Event.AgentRegistrationExpired.coder.json(value)
                case .agentRegistrationOrganizationSwitched(let value): return try WorkOS.Event.AgentRegistrationOrganizationSwitched.coder.json(value)
                case .agentRegistrationRefreshed(let value): return try WorkOS.Event.AgentRegistrationRefreshed.coder.json(value)
                case .agentRegistrationRevoked(let value): return try WorkOS.Event.AgentRegistrationRevoked.coder.json(value)
                case .apiKeyCreated(let value): return try WorkOS.Event.ApiKeyCreated.coder.json(value)
                case .apiKeyRevoked(let value): return try WorkOS.Event.ApiKeyRevoked.coder.json(value)
                case .apiKeyUpdated(let value): return try WorkOS.Event.ApiKeyUpdated.coder.json(value)
                case .applicationClientAccessDenied(let value): return try WorkOS.Event.ApplicationClientAccessDenied.coder.json(value)
                case .applicationGrantCreated(let value): return try WorkOS.Event.ApplicationGrantCreated.coder.json(value)
                case .applicationGrantDownscoped(let value): return try WorkOS.Event.ApplicationGrantDownscoped.coder.json(value)
                case .applicationGrantRevoked(let value): return try WorkOS.Event.ApplicationGrantRevoked.coder.json(value)
                case .applicationTokenExchangeFailed(let value): return try WorkOS.Event.ApplicationTokenExchangeFailed.coder.json(value)
                case .applicationTokenExchangeSucceeded(let value): return try WorkOS.Event.ApplicationTokenExchangeSucceeded.coder.json(value)
                case .authenticationEmailVerificationFailed(let value): return try WorkOS.Event.AuthenticationEmailVerificationFailed.coder.json(value)
                case .authenticationEmailVerificationSucceeded(let value): return try WorkOS.Event.AuthenticationEmailVerificationSucceeded.coder.json(value)
                case .authenticationFactorCreated(let value): return try WorkOS.Event.AuthenticationFactorCreated.coder.json(value)
                case .authenticationFactorDeleted(let value): return try WorkOS.Event.AuthenticationFactorDeleted.coder.json(value)
                case .authenticationFactorVerified(let value): return try WorkOS.Event.AuthenticationFactorVerified.coder.json(value)
                case .authenticationMagicAuthFailed(let value): return try WorkOS.Event.AuthenticationMagicAuthFailed.coder.json(value)
                case .authenticationMagicAuthSucceeded(let value): return try WorkOS.Event.AuthenticationMagicAuthSucceeded.coder.json(value)
                case .authenticationMfaFailed(let value): return try WorkOS.Event.AuthenticationMfaFailed.coder.json(value)
                case .authenticationMfaSucceeded(let value): return try WorkOS.Event.AuthenticationMfaSucceeded.coder.json(value)
                case .authenticationOauthFailed(let value): return try WorkOS.Event.AuthenticationOauthFailed.coder.json(value)
                case .authenticationOauthSucceeded(let value): return try WorkOS.Event.AuthenticationOauthSucceeded.coder.json(value)
                case .authenticationPasskeyFailed(let value): return try WorkOS.Event.AuthenticationPasskeyFailed.coder.json(value)
                case .authenticationPasskeySucceeded(let value): return try WorkOS.Event.AuthenticationPasskeySucceeded.coder.json(value)
                case .authenticationPasswordFailed(let value): return try WorkOS.Event.AuthenticationPasswordFailed.coder.json(value)
                case .authenticationPasswordSucceeded(let value): return try WorkOS.Event.AuthenticationPasswordSucceeded.coder.json(value)
                case .authenticationRadarRiskDetected(let value): return try WorkOS.Event.AuthenticationRadarRiskDetected.coder.json(value)
                case .authenticationReauthenticationSucceeded(let value): return try WorkOS.Event.AuthenticationReauthenticationSucceeded.coder.json(value)
                case .authenticationSsoFailed(let value): return try WorkOS.Event.AuthenticationSsoFailed.coder.json(value)
                case .authenticationSsoStarted(let value): return try WorkOS.Event.AuthenticationSsoStarted.coder.json(value)
                case .authenticationSsoSucceeded(let value): return try WorkOS.Event.AuthenticationSsoSucceeded.coder.json(value)
                case .authenticationSsoTimedOut(let value): return try WorkOS.Event.AuthenticationSsoTimedOut.coder.json(value)
                case .connectionActivated(let value): return try WorkOS.Event.ConnectionActivated.coder.json(value)
                case .connectionDeactivated(let value): return try WorkOS.Event.ConnectionDeactivated.coder.json(value)
                case .connectionDeleted(let value): return try WorkOS.Event.ConnectionDeleted.coder.json(value)
                case .connectionSamlCertificateRenewalRequired(let value): return try WorkOS.Event.ConnectionSamlCertificateRenewalRequired.coder.json(value)
                case .connectionSamlCertificateRenewed(let value): return try WorkOS.Event.ConnectionSamlCertificateRenewed.coder.json(value)
                case .connectionSamlCertificateReplaced(let value): return try WorkOS.Event.ConnectionSamlCertificateReplaced.coder.json(value)
                case .connectionSamlCertificateRetired(let value): return try WorkOS.Event.ConnectionSamlCertificateRetired.coder.json(value)
                case .dsyncActivated(let value): return try WorkOS.Event.DsyncActivated.coder.json(value)
                case .dsyncDeleted(let value): return try WorkOS.Event.DsyncDeleted.coder.json(value)
                case .dsyncGroupCreated(let value): return try WorkOS.Event.DsyncGroupCreated.coder.json(value)
                case .dsyncGroupDeleted(let value): return try WorkOS.Event.DsyncGroupDeleted.coder.json(value)
                case .dsyncGroupUpdated(let value): return try WorkOS.Event.DsyncGroupUpdated.coder.json(value)
                case .dsyncTokenCreated(let value): return try WorkOS.Event.DsyncTokenCreated.coder.json(value)
                case .dsyncTokenRevoked(let value): return try WorkOS.Event.DsyncTokenRevoked.coder.json(value)
                case .dsyncGroupUserAdded(let value): return try WorkOS.Event.DsyncGroupUserAdded.coder.json(value)
                case .dsyncUserCreated(let value): return try WorkOS.Event.DsyncUserCreated.coder.json(value)
                case .dsyncUserDeleted(let value): return try WorkOS.Event.DsyncUserDeleted.coder.json(value)
                case .dsyncGroupUserRemoved(let value): return try WorkOS.Event.DsyncGroupUserRemoved.coder.json(value)
                case .dsyncUserUpdated(let value): return try WorkOS.Event.DsyncUserUpdated.coder.json(value)
                case .emailVerificationCreated(let value): return try WorkOS.Event.EmailVerificationCreated.coder.json(value)
                case .featureFlagsFlagCreated(let value): return try WorkOS.Event.FeatureFlagsFlagCreated.coder.json(value)
                case .featureFlagsFlagDeleted(let value): return try WorkOS.Event.FeatureFlagsFlagDeleted.coder.json(value)
                case .featureFlagsFlagRuleCreated(let value): return try WorkOS.Event.FeatureFlagsFlagRuleCreated.coder.json(value)
                case .featureFlagsFlagRuleDeleted(let value): return try WorkOS.Event.FeatureFlagsFlagRuleDeleted.coder.json(value)
                case .featureFlagsFlagRuleUpdated(let value): return try WorkOS.Event.FeatureFlagsFlagRuleUpdated.coder.json(value)
                case .featureFlagsFlagUpdated(let value): return try WorkOS.Event.FeatureFlagsFlagUpdated.coder.json(value)
                case .flagCreated(let value): return try WorkOS.Event.FlagCreated.coder.json(value)
                case .flagDeleted(let value): return try WorkOS.Event.FlagDeleted.coder.json(value)
                case .flagRuleUpdated(let value): return try WorkOS.Event.FlagRuleUpdated.coder.json(value)
                case .featureFlagsFlagTargetCreated(let value): return try WorkOS.Event.FeatureFlagsFlagTargetCreated.coder.json(value)
                case .featureFlagsFlagTargetDeleted(let value): return try WorkOS.Event.FeatureFlagsFlagTargetDeleted.coder.json(value)
                case .flagUpdated(let value): return try WorkOS.Event.FlagUpdated.coder.json(value)
                case .groupCreated(let value): return try WorkOS.Event.GroupCreated.coder.json(value)
                case .groupDeleted(let value): return try WorkOS.Event.GroupDeleted.coder.json(value)
                case .groupMemberAdded(let value): return try WorkOS.Event.GroupMemberAdded.coder.json(value)
                case .groupMemberRemoved(let value): return try WorkOS.Event.GroupMemberRemoved.coder.json(value)
                case .groupUpdated(let value): return try WorkOS.Event.GroupUpdated.coder.json(value)
                case .invitationAccepted(let value): return try WorkOS.Event.InvitationAccepted.coder.json(value)
                case .invitationCreated(let value): return try WorkOS.Event.InvitationCreated.coder.json(value)
                case .invitationResent(let value): return try WorkOS.Event.InvitationResent.coder.json(value)
                case .invitationRevoked(let value): return try WorkOS.Event.InvitationRevoked.coder.json(value)
                case .issuerTrustCreated(let value): return try WorkOS.Event.IssuerTrustCreated.coder.json(value)
                case .issuerTrustDeleted(let value): return try WorkOS.Event.IssuerTrustDeleted.coder.json(value)
                case .issuerTrustUpdated(let value): return try WorkOS.Event.IssuerTrustUpdated.coder.json(value)
                case .magicAuthCreated(let value): return try WorkOS.Event.MagicAuthCreated.coder.json(value)
                case .organizationCreated(let value): return try WorkOS.Event.OrganizationCreated.coder.json(value)
                case .organizationDeleted(let value): return try WorkOS.Event.OrganizationDeleted.coder.json(value)
                case .organizationDomainCreated(let value): return try WorkOS.Event.OrganizationDomainCreated.coder.json(value)
                case .organizationDomainDeleted(let value): return try WorkOS.Event.OrganizationDomainDeleted.coder.json(value)
                case .organizationDomainUpdated(let value): return try WorkOS.Event.OrganizationDomainUpdated.coder.json(value)
                default: break
                }
                switch value {
                case .organizationDomainVerificationFailed(let value): return try WorkOS.Event.OrganizationDomainVerificationFailed.coder.json(value)
                case .organizationDomainVerified(let value): return try WorkOS.Event.OrganizationDomainVerified.coder.json(value)
                case .organizationMembershipCreated(let value): return try WorkOS.Event.OrganizationMembershipCreated.coder.json(value)
                case .organizationMembershipDeleted(let value): return try WorkOS.Event.OrganizationMembershipDeleted.coder.json(value)
                case .organizationMembershipUpdated(let value): return try WorkOS.Event.OrganizationMembershipUpdated.coder.json(value)
                case .organizationRoleCreated(let value): return try WorkOS.Event.OrganizationRoleCreated.coder.json(value)
                case .organizationRoleDeleted(let value): return try WorkOS.Event.OrganizationRoleDeleted.coder.json(value)
                case .organizationRoleUpdated(let value): return try WorkOS.Event.OrganizationRoleUpdated.coder.json(value)
                case .organizationUpdated(let value): return try WorkOS.Event.OrganizationUpdated.coder.json(value)
                case .passwordResetCreated(let value): return try WorkOS.Event.PasswordResetCreated.coder.json(value)
                case .passwordResetSucceeded(let value): return try WorkOS.Event.PasswordResetSucceeded.coder.json(value)
                case .permissionCreated(let value): return try WorkOS.Event.PermissionCreated.coder.json(value)
                case .permissionDeleted(let value): return try WorkOS.Event.PermissionDeleted.coder.json(value)
                case .permissionUpdated(let value): return try WorkOS.Event.PermissionUpdated.coder.json(value)
                case .pipesAccountConnectionAddFailed(let value): return try WorkOS.Event.PipesAccountConnectionAddFailed.coder.json(value)
                case .pipesAccountConnectionConnected(let value): return try WorkOS.Event.PipesAccountConnectionConnected.coder.json(value)
                case .pipesAccountConnectionConnectionFailed(let value): return try WorkOS.Event.PipesAccountConnectionConnectionFailed.coder.json(value)
                case .pipesAccountConnectionDisconnected(let value): return try WorkOS.Event.PipesAccountConnectionDisconnected.coder.json(value)
                case .pipesAccountConnectionReauthorizationNeeded(let value): return try WorkOS.Event.PipesAccountConnectionReauthorizationNeeded.coder.json(value)
                case .pipesConnectedAccountConnected(let value): return try WorkOS.Event.PipesConnectedAccountConnected.coder.json(value)
                case .pipesConnectedAccountConnectionFailed(let value): return try WorkOS.Event.PipesConnectedAccountConnectionFailed.coder.json(value)
                case .pipesConnectedAccountDisconnected(let value): return try WorkOS.Event.PipesConnectedAccountDisconnected.coder.json(value)
                case .pipesConnectedAccountReauthorizationNeeded(let value): return try WorkOS.Event.PipesConnectedAccountReauthorizationNeeded.coder.json(value)
                case .protectedResourceCreated(let value): return try WorkOS.Event.ProtectedResourceCreated.coder.json(value)
                case .protectedResourceDeleted(let value): return try WorkOS.Event.ProtectedResourceDeleted.coder.json(value)
                case .protectedResourceUpdated(let value): return try WorkOS.Event.ProtectedResourceUpdated.coder.json(value)
                case .radarChallengeCreated(let value): return try WorkOS.Event.RadarChallengeCreated.coder.json(value)
                case .resourceExportCompleted(let value): return try WorkOS.Event.ResourceExportCompleted.coder.json(value)
                case .resourceExportCreated(let value): return try WorkOS.Event.ResourceExportCreated.coder.json(value)
                case .resourceExportDownloaded(let value): return try WorkOS.Event.ResourceExportDownloaded.coder.json(value)
                case .resourceExportFailed(let value): return try WorkOS.Event.ResourceExportFailed.coder.json(value)
                case .roleCreated(let value): return try WorkOS.Event.RoleCreated.coder.json(value)
                case .roleDeleted(let value): return try WorkOS.Event.RoleDeleted.coder.json(value)
                case .roleUpdated(let value): return try WorkOS.Event.RoleUpdated.coder.json(value)
                case .sessionCreated(let value): return try WorkOS.Event.SessionCreated.coder.json(value)
                case .sessionRevoked(let value): return try WorkOS.Event.SessionRevoked.coder.json(value)
                case .userCreated(let value): return try WorkOS.Event.UserCreated.coder.json(value)
                case .userDeleted(let value): return try WorkOS.Event.UserDeleted.coder.json(value)
                case .userUpdated(let value): return try WorkOS.Event.UserUpdated.coder.json(value)
                case .vaultByokKeyDeleted(let value): return try WorkOS.Event.VaultByokKeyDeleted.coder.json(value)
                case .vaultByokKeyVerificationCompleted(let value): return try WorkOS.Event.VaultByokKeyVerificationCompleted.coder.json(value)
                case .vaultDataCreated(let value): return try WorkOS.Event.VaultDataCreated.coder.json(value)
                case .vaultDataDeleted(let value): return try WorkOS.Event.VaultDataDeleted.coder.json(value)
                case .vaultDataRead(let value): return try WorkOS.Event.VaultDataRead.coder.json(value)
                case .vaultDataUpdated(let value): return try WorkOS.Event.VaultDataUpdated.coder.json(value)
                case .vaultDekDecrypted(let value): return try WorkOS.Event.VaultDekDecrypted.coder.json(value)
                case .vaultDekRead(let value): return try WorkOS.Event.VaultDekRead.coder.json(value)
                case .vaultDekRekeyed(let value): return try WorkOS.Event.VaultDekRekeyed.coder.json(value)
                case .vaultKekCreated(let value): return try WorkOS.Event.VaultKekCreated.coder.json(value)
                case .vaultKekDeleted(let value): return try WorkOS.Event.VaultKekDeleted.coder.json(value)
                case .vaultMetadataRead(let value): return try WorkOS.Event.VaultMetadataRead.coder.json(value)
                case .vaultNamesListed(let value): return try WorkOS.Event.VaultNamesListed.coder.json(value)
                case .waitlistUserApproved(let value): return try WorkOS.Event.WaitlistUserApproved.coder.json(value)
                case .waitlistUserCreated(let value): return try WorkOS.Event.WaitlistUserCreated.coder.json(value)
                case .waitlistUserDenied(let value): return try WorkOS.Event.WaitlistUserDenied.coder.json(value)
                default: break
                }
                throw .unknown
            }
        )
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionAuthenticationDenied: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ActionAuthenticationDenied.Object
        public var id: String
        public let event: WorkOS.Event.ActionAuthenticationDenied.Event
        public var data: WorkOS.Event.ActionAuthenticationDenied.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.ActionAuthenticationDenied.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .actionAuthenticationDenied
        }

        private init(
            object: WorkOS.Event.ActionAuthenticationDenied.Object,
            id: String,
            event: WorkOS.Event.ActionAuthenticationDenied.Event,
            data: WorkOS.Event.ActionAuthenticationDenied.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ActionUserRegistrationDenied: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ActionUserRegistrationDenied.Object
        public var id: String
        public let event: WorkOS.Event.ActionUserRegistrationDenied.Event
        public var data: WorkOS.Event.ActionUserRegistrationDenied.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.ActionUserRegistrationDenied.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .actionUserRegistrationDenied
        }

        private init(
            object: WorkOS.Event.ActionUserRegistrationDenied.Object,
            id: String,
            event: WorkOS.Event.ActionUserRegistrationDenied.Event,
            data: WorkOS.Event.ActionUserRegistrationDenied.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentBlueprintCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AgentBlueprintCreated.Object
        public var id: String
        public let event: WorkOS.Event.AgentBlueprintCreated.Event
        public var data: WorkOS.Event.AgentBlueprintCreated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AgentBlueprintCreated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .agentBlueprintCreated
        }

        private init(
            object: WorkOS.Event.AgentBlueprintCreated.Object,
            id: String,
            event: WorkOS.Event.AgentBlueprintCreated.Event,
            data: WorkOS.Event.AgentBlueprintCreated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentBlueprintDeleted: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AgentBlueprintDeleted.Object
        public var id: String
        public let event: WorkOS.Event.AgentBlueprintDeleted.Event
        public var data: WorkOS.Event.AgentBlueprintDeleted.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AgentBlueprintDeleted.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .agentBlueprintDeleted
        }

        private init(
            object: WorkOS.Event.AgentBlueprintDeleted.Object,
            id: String,
            event: WorkOS.Event.AgentBlueprintDeleted.Event,
            data: WorkOS.Event.AgentBlueprintDeleted.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentBlueprintUpdated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AgentBlueprintUpdated.Object
        public var id: String
        public let event: WorkOS.Event.AgentBlueprintUpdated.Event
        public var data: WorkOS.Event.AgentBlueprintUpdated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AgentBlueprintUpdated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .agentBlueprintUpdated
        }

        private init(
            object: WorkOS.Event.AgentBlueprintUpdated.Object,
            id: String,
            event: WorkOS.Event.AgentBlueprintUpdated.Event,
            data: WorkOS.Event.AgentBlueprintUpdated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentIdentityDeleted: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AgentIdentityDeleted.Object
        public var id: String
        public let event: WorkOS.Event.AgentIdentityDeleted.Event
        public var data: WorkOS.Event.AgentIdentityDeleted.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AgentIdentityDeleted.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .agentIdentityDeleted
        }

        private init(
            object: WorkOS.Event.AgentIdentityDeleted.Object,
            id: String,
            event: WorkOS.Event.AgentIdentityDeleted.Event,
            data: WorkOS.Event.AgentIdentityDeleted.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentIdentityMerged: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AgentIdentityMerged.Object
        public var id: String
        public let event: WorkOS.Event.AgentIdentityMerged.Event
        public var data: WorkOS.Event.AgentIdentityMerged.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AgentIdentityMerged.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .agentIdentityMerged
        }

        private init(
            object: WorkOS.Event.AgentIdentityMerged.Object,
            id: String,
            event: WorkOS.Event.AgentIdentityMerged.Event,
            data: WorkOS.Event.AgentIdentityMerged.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentInstanceCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AgentInstanceCreated.Object
        public var id: String
        public let event: WorkOS.Event.AgentInstanceCreated.Event
        public var data: WorkOS.Event.AgentInstanceCreated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AgentInstanceCreated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .agentInstanceCreated
        }

        private init(
            object: WorkOS.Event.AgentInstanceCreated.Object,
            id: String,
            event: WorkOS.Event.AgentInstanceCreated.Event,
            data: WorkOS.Event.AgentInstanceCreated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentInstanceDeleted: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AgentInstanceDeleted.Object
        public var id: String
        public let event: WorkOS.Event.AgentInstanceDeleted.Event
        public var data: WorkOS.Event.AgentInstanceDeleted.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AgentInstanceDeleted.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .agentInstanceDeleted
        }

        private init(
            object: WorkOS.Event.AgentInstanceDeleted.Object,
            id: String,
            event: WorkOS.Event.AgentInstanceDeleted.Event,
            data: WorkOS.Event.AgentInstanceDeleted.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentInstanceSessionCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AgentInstanceSessionCreated.Object
        public var id: String
        public let event: WorkOS.Event.AgentInstanceSessionCreated.Event
        public var data: WorkOS.Event.AgentInstanceSessionCreated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AgentInstanceSessionCreated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .agentInstanceSessionCreated
        }

        private init(
            object: WorkOS.Event.AgentInstanceSessionCreated.Object,
            id: String,
            event: WorkOS.Event.AgentInstanceSessionCreated.Event,
            data: WorkOS.Event.AgentInstanceSessionCreated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentInstanceSessionRevoked: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AgentInstanceSessionRevoked.Object
        public var id: String
        public let event: WorkOS.Event.AgentInstanceSessionRevoked.Event
        public var data: WorkOS.Event.AgentInstanceSessionRevoked.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AgentInstanceSessionRevoked.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .agentInstanceSessionRevoked
        }

        private init(
            object: WorkOS.Event.AgentInstanceSessionRevoked.Object,
            id: String,
            event: WorkOS.Event.AgentInstanceSessionRevoked.Event,
            data: WorkOS.Event.AgentInstanceSessionRevoked.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentRegistrationClaimAttemptCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AgentRegistrationClaimAttemptCreated.Object
        public var id: String
        public let event: WorkOS.Event.AgentRegistrationClaimAttemptCreated.Event
        public var data: WorkOS.Event.AgentRegistrationClaimAttemptCreated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AgentRegistrationClaimAttemptCreated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .agentRegistrationClaimAttemptCreated
        }

        private init(
            object: WorkOS.Event.AgentRegistrationClaimAttemptCreated.Object,
            id: String,
            event: WorkOS.Event.AgentRegistrationClaimAttemptCreated.Event,
            data: WorkOS.Event.AgentRegistrationClaimAttemptCreated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentRegistrationClaimCompleted: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AgentRegistrationClaimCompleted.Object
        public var id: String
        public let event: WorkOS.Event.AgentRegistrationClaimCompleted.Event
        public var data: WorkOS.Event.AgentRegistrationClaimCompleted.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AgentRegistrationClaimCompleted.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .agentRegistrationClaimCompleted
        }

        private init(
            object: WorkOS.Event.AgentRegistrationClaimCompleted.Object,
            id: String,
            event: WorkOS.Event.AgentRegistrationClaimCompleted.Event,
            data: WorkOS.Event.AgentRegistrationClaimCompleted.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentRegistrationCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AgentRegistrationCreated.Object
        public var id: String
        public let event: WorkOS.Event.AgentRegistrationCreated.Event
        public var data: WorkOS.Event.AgentRegistrationCreated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AgentRegistrationCreated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .agentRegistrationCreated
        }

        private init(
            object: WorkOS.Event.AgentRegistrationCreated.Object,
            id: String,
            event: WorkOS.Event.AgentRegistrationCreated.Event,
            data: WorkOS.Event.AgentRegistrationCreated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentRegistrationCredentialIssued: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AgentRegistrationCredentialIssued.Object
        public var id: String
        public let event: WorkOS.Event.AgentRegistrationCredentialIssued.Event
        public var data: WorkOS.Event.AgentRegistrationCredentialIssued.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AgentRegistrationCredentialIssued.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .agentRegistrationCredentialIssued
        }

        private init(
            object: WorkOS.Event.AgentRegistrationCredentialIssued.Object,
            id: String,
            event: WorkOS.Event.AgentRegistrationCredentialIssued.Event,
            data: WorkOS.Event.AgentRegistrationCredentialIssued.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentRegistrationDeleted: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AgentRegistrationDeleted.Object
        public var id: String
        public let event: WorkOS.Event.AgentRegistrationDeleted.Event
        public var data: WorkOS.Event.AgentRegistrationDeleted.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AgentRegistrationDeleted.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .agentRegistrationDeleted
        }

        private init(
            object: WorkOS.Event.AgentRegistrationDeleted.Object,
            id: String,
            event: WorkOS.Event.AgentRegistrationDeleted.Event,
            data: WorkOS.Event.AgentRegistrationDeleted.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentRegistrationExpired: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AgentRegistrationExpired.Object
        public var id: String
        public let event: WorkOS.Event.AgentRegistrationExpired.Event
        public var data: WorkOS.Event.AgentRegistrationExpired.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AgentRegistrationExpired.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .agentRegistrationExpired
        }

        private init(
            object: WorkOS.Event.AgentRegistrationExpired.Object,
            id: String,
            event: WorkOS.Event.AgentRegistrationExpired.Event,
            data: WorkOS.Event.AgentRegistrationExpired.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentRegistrationOrganizationSwitched: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AgentRegistrationOrganizationSwitched.Object
        public var id: String
        public let event: WorkOS.Event.AgentRegistrationOrganizationSwitched.Event
        public var data: WorkOS.Event.AgentRegistrationOrganizationSwitched.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AgentRegistrationOrganizationSwitched.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .agentRegistrationOrganizationSwitched
        }

        private init(
            object: WorkOS.Event.AgentRegistrationOrganizationSwitched.Object,
            id: String,
            event: WorkOS.Event.AgentRegistrationOrganizationSwitched.Event,
            data: WorkOS.Event.AgentRegistrationOrganizationSwitched.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentRegistrationRefreshed: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AgentRegistrationRefreshed.Object
        public var id: String
        public let event: WorkOS.Event.AgentRegistrationRefreshed.Event
        public var data: WorkOS.Event.AgentRegistrationRefreshed.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AgentRegistrationRefreshed.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .agentRegistrationRefreshed
        }

        private init(
            object: WorkOS.Event.AgentRegistrationRefreshed.Object,
            id: String,
            event: WorkOS.Event.AgentRegistrationRefreshed.Event,
            data: WorkOS.Event.AgentRegistrationRefreshed.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AgentRegistrationRevoked: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AgentRegistrationRevoked.Object
        public var id: String
        public let event: WorkOS.Event.AgentRegistrationRevoked.Event
        public var data: WorkOS.Event.AgentRegistrationRevoked.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AgentRegistrationRevoked.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .agentRegistrationRevoked
        }

        private init(
            object: WorkOS.Event.AgentRegistrationRevoked.Object,
            id: String,
            event: WorkOS.Event.AgentRegistrationRevoked.Event,
            data: WorkOS.Event.AgentRegistrationRevoked.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeyCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ApiKeyCreated.Object
        public var id: String
        public let event: WorkOS.Event.ApiKeyCreated.Event
        public var data: WorkOS.Event.ApiKeyCreated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.ApiKeyCreated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .apiKeyCreated
        }

        private init(
            object: WorkOS.Event.ApiKeyCreated.Object,
            id: String,
            event: WorkOS.Event.ApiKeyCreated.Event,
            data: WorkOS.Event.ApiKeyCreated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeyRevoked: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ApiKeyRevoked.Object
        public var id: String
        public let event: WorkOS.Event.ApiKeyRevoked.Event
        public var data: WorkOS.Event.ApiKeyRevoked.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.ApiKeyRevoked.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .apiKeyRevoked
        }

        private init(
            object: WorkOS.Event.ApiKeyRevoked.Object,
            id: String,
            event: WorkOS.Event.ApiKeyRevoked.Event,
            data: WorkOS.Event.ApiKeyRevoked.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApiKeyUpdated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ApiKeyUpdated.Object
        public var id: String
        public let event: WorkOS.Event.ApiKeyUpdated.Event
        public var data: WorkOS.Event.ApiKeyUpdated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.ApiKeyUpdated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .apiKeyUpdated
        }

        private init(
            object: WorkOS.Event.ApiKeyUpdated.Object,
            id: String,
            event: WorkOS.Event.ApiKeyUpdated.Event,
            data: WorkOS.Event.ApiKeyUpdated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationClientAccessDenied: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ApplicationClientAccessDenied.Object
        public var id: String
        public let event: WorkOS.Event.ApplicationClientAccessDenied.Event
        public var data: WorkOS.Event.ApplicationClientAccessDenied.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.ApplicationClientAccessDenied.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .applicationClientAccessDenied
        }

        private init(
            object: WorkOS.Event.ApplicationClientAccessDenied.Object,
            id: String,
            event: WorkOS.Event.ApplicationClientAccessDenied.Event,
            data: WorkOS.Event.ApplicationClientAccessDenied.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationGrantCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ApplicationGrantCreated.Object
        public var id: String
        public let event: WorkOS.Event.ApplicationGrantCreated.Event
        public var data: WorkOS.Event.ApplicationGrantCreated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        @inline(never)
        public init(id: String, data: WorkOS.Event.ApplicationGrantCreated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .applicationGrantCreated
        }

        private init(
            object: WorkOS.Event.ApplicationGrantCreated.Object,
            id: String,
            event: WorkOS.Event.ApplicationGrantCreated.Event,
            data: WorkOS.Event.ApplicationGrantCreated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationGrantDownscoped: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ApplicationGrantDownscoped.Object
        public var id: String
        public let event: WorkOS.Event.ApplicationGrantDownscoped.Event
        public var data: WorkOS.Event.ApplicationGrantDownscoped.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.ApplicationGrantDownscoped.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .applicationGrantDownscoped
        }

        private init(
            object: WorkOS.Event.ApplicationGrantDownscoped.Object,
            id: String,
            event: WorkOS.Event.ApplicationGrantDownscoped.Event,
            data: WorkOS.Event.ApplicationGrantDownscoped.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationGrantRevoked: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ApplicationGrantRevoked.Object
        public var id: String
        public let event: WorkOS.Event.ApplicationGrantRevoked.Event
        public var data: WorkOS.Event.ApplicationGrantRevoked.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.ApplicationGrantRevoked.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .applicationGrantRevoked
        }

        private init(
            object: WorkOS.Event.ApplicationGrantRevoked.Object,
            id: String,
            event: WorkOS.Event.ApplicationGrantRevoked.Event,
            data: WorkOS.Event.ApplicationGrantRevoked.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationTokenExchangeFailed: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ApplicationTokenExchangeFailed.Object
        public var id: String
        public let event: WorkOS.Event.ApplicationTokenExchangeFailed.Event
        public var data: WorkOS.Event.ApplicationTokenExchangeFailed.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.ApplicationTokenExchangeFailed.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .applicationTokenExchangeFailed
        }

        private init(
            object: WorkOS.Event.ApplicationTokenExchangeFailed.Object,
            id: String,
            event: WorkOS.Event.ApplicationTokenExchangeFailed.Event,
            data: WorkOS.Event.ApplicationTokenExchangeFailed.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ApplicationTokenExchangeSucceeded: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ApplicationTokenExchangeSucceeded.Object
        public var id: String
        public let event: WorkOS.Event.ApplicationTokenExchangeSucceeded.Event
        public var data: WorkOS.Event.ApplicationTokenExchangeSucceeded.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.ApplicationTokenExchangeSucceeded.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .applicationTokenExchangeSucceeded
        }

        private init(
            object: WorkOS.Event.ApplicationTokenExchangeSucceeded.Object,
            id: String,
            event: WorkOS.Event.ApplicationTokenExchangeSucceeded.Event,
            data: WorkOS.Event.ApplicationTokenExchangeSucceeded.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationEmailVerificationFailed: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AuthenticationEmailVerificationFailed.Object
        public var id: String
        public let event: WorkOS.Event.AuthenticationEmailVerificationFailed.Event
        public var data: WorkOS.Event.AuthenticationEmailVerificationFailed.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AuthenticationEmailVerificationFailed.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .authenticationEmailVerificationFailed
        }

        private init(
            object: WorkOS.Event.AuthenticationEmailVerificationFailed.Object,
            id: String,
            event: WorkOS.Event.AuthenticationEmailVerificationFailed.Event,
            data: WorkOS.Event.AuthenticationEmailVerificationFailed.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationEmailVerificationSucceeded: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AuthenticationEmailVerificationSucceeded.Object
        public var id: String
        public let event: WorkOS.Event.AuthenticationEmailVerificationSucceeded.Event
        public var data: WorkOS.Event.AuthenticationEmailVerificationSucceeded.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AuthenticationEmailVerificationSucceeded.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .authenticationEmailVerificationSucceeded
        }

        private init(
            object: WorkOS.Event.AuthenticationEmailVerificationSucceeded.Object,
            id: String,
            event: WorkOS.Event.AuthenticationEmailVerificationSucceeded.Event,
            data: WorkOS.Event.AuthenticationEmailVerificationSucceeded.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationFactorCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AuthenticationFactorCreated.Object
        public var id: String
        public let event: WorkOS.Event.AuthenticationFactorCreated.Event
        public var data: WorkOS.AuthenticationFactor
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.AuthenticationFactor, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .authenticationFactorCreated
        }

        private init(
            object: WorkOS.Event.AuthenticationFactorCreated.Object,
            id: String,
            event: WorkOS.Event.AuthenticationFactorCreated.Event,
            data: WorkOS.AuthenticationFactor,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationFactorDeleted: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AuthenticationFactorDeleted.Object
        public var id: String
        public let event: WorkOS.Event.AuthenticationFactorDeleted.Event
        public var data: WorkOS.AuthenticationFactor
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.AuthenticationFactor, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .authenticationFactorDeleted
        }

        private init(
            object: WorkOS.Event.AuthenticationFactorDeleted.Object,
            id: String,
            event: WorkOS.Event.AuthenticationFactorDeleted.Event,
            data: WorkOS.AuthenticationFactor,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationFactorVerified: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AuthenticationFactorVerified.Object
        public var id: String
        public let event: WorkOS.Event.AuthenticationFactorVerified.Event
        public var data: WorkOS.AuthenticationFactor
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.AuthenticationFactor, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .authenticationFactorVerified
        }

        private init(
            object: WorkOS.Event.AuthenticationFactorVerified.Object,
            id: String,
            event: WorkOS.Event.AuthenticationFactorVerified.Event,
            data: WorkOS.AuthenticationFactor,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationMagicAuthFailed: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AuthenticationMagicAuthFailed.Object
        public var id: String
        public let event: WorkOS.Event.AuthenticationMagicAuthFailed.Event
        public var data: WorkOS.Event.AuthenticationMagicAuthFailed.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AuthenticationMagicAuthFailed.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .authenticationMagicAuthFailed
        }

        private init(
            object: WorkOS.Event.AuthenticationMagicAuthFailed.Object,
            id: String,
            event: WorkOS.Event.AuthenticationMagicAuthFailed.Event,
            data: WorkOS.Event.AuthenticationMagicAuthFailed.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationMagicAuthSucceeded: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AuthenticationMagicAuthSucceeded.Object
        public var id: String
        public let event: WorkOS.Event.AuthenticationMagicAuthSucceeded.Event
        public var data: WorkOS.Event.AuthenticationMagicAuthSucceeded.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AuthenticationMagicAuthSucceeded.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .authenticationMagicAuthSucceeded
        }

        private init(
            object: WorkOS.Event.AuthenticationMagicAuthSucceeded.Object,
            id: String,
            event: WorkOS.Event.AuthenticationMagicAuthSucceeded.Event,
            data: WorkOS.Event.AuthenticationMagicAuthSucceeded.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationMfaFailed: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AuthenticationMfaFailed.Object
        public var id: String
        public let event: WorkOS.Event.AuthenticationMfaFailed.Event
        public var data: WorkOS.Event.AuthenticationMfaFailed.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AuthenticationMfaFailed.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .authenticationMfaFailed
        }

        private init(
            object: WorkOS.Event.AuthenticationMfaFailed.Object,
            id: String,
            event: WorkOS.Event.AuthenticationMfaFailed.Event,
            data: WorkOS.Event.AuthenticationMfaFailed.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationMfaSucceeded: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AuthenticationMfaSucceeded.Object
        public var id: String
        public let event: WorkOS.Event.AuthenticationMfaSucceeded.Event
        public var data: WorkOS.Event.AuthenticationMfaSucceeded.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AuthenticationMfaSucceeded.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .authenticationMfaSucceeded
        }

        private init(
            object: WorkOS.Event.AuthenticationMfaSucceeded.Object,
            id: String,
            event: WorkOS.Event.AuthenticationMfaSucceeded.Event,
            data: WorkOS.Event.AuthenticationMfaSucceeded.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationOauthFailed: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AuthenticationOauthFailed.Object
        public var id: String
        public let event: WorkOS.Event.AuthenticationOauthFailed.Event
        public var data: WorkOS.Event.AuthenticationOauthFailed.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AuthenticationOauthFailed.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .authenticationOauthFailed
        }

        private init(
            object: WorkOS.Event.AuthenticationOauthFailed.Object,
            id: String,
            event: WorkOS.Event.AuthenticationOauthFailed.Event,
            data: WorkOS.Event.AuthenticationOauthFailed.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationOauthSucceeded: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AuthenticationOauthSucceeded.Object
        public var id: String
        public let event: WorkOS.Event.AuthenticationOauthSucceeded.Event
        public var data: WorkOS.Event.AuthenticationOauthSucceeded.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AuthenticationOauthSucceeded.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .authenticationOauthSucceeded
        }

        private init(
            object: WorkOS.Event.AuthenticationOauthSucceeded.Object,
            id: String,
            event: WorkOS.Event.AuthenticationOauthSucceeded.Event,
            data: WorkOS.Event.AuthenticationOauthSucceeded.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationPasskeyFailed: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AuthenticationPasskeyFailed.Object
        public var id: String
        public let event: WorkOS.Event.AuthenticationPasskeyFailed.Event
        public var data: WorkOS.Event.AuthenticationPasskeyFailed.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AuthenticationPasskeyFailed.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .authenticationPasskeyFailed
        }

        private init(
            object: WorkOS.Event.AuthenticationPasskeyFailed.Object,
            id: String,
            event: WorkOS.Event.AuthenticationPasskeyFailed.Event,
            data: WorkOS.Event.AuthenticationPasskeyFailed.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationPasskeySucceeded: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AuthenticationPasskeySucceeded.Object
        public var id: String
        public let event: WorkOS.Event.AuthenticationPasskeySucceeded.Event
        public var data: WorkOS.Event.AuthenticationPasskeySucceeded.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AuthenticationPasskeySucceeded.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .authenticationPasskeySucceeded
        }

        private init(
            object: WorkOS.Event.AuthenticationPasskeySucceeded.Object,
            id: String,
            event: WorkOS.Event.AuthenticationPasskeySucceeded.Event,
            data: WorkOS.Event.AuthenticationPasskeySucceeded.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationPasswordFailed: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AuthenticationPasswordFailed.Object
        public var id: String
        public let event: WorkOS.Event.AuthenticationPasswordFailed.Event
        public var data: WorkOS.Event.AuthenticationPasswordFailed.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AuthenticationPasswordFailed.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .authenticationPasswordFailed
        }

        private init(
            object: WorkOS.Event.AuthenticationPasswordFailed.Object,
            id: String,
            event: WorkOS.Event.AuthenticationPasswordFailed.Event,
            data: WorkOS.Event.AuthenticationPasswordFailed.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationPasswordSucceeded: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AuthenticationPasswordSucceeded.Object
        public var id: String
        public let event: WorkOS.Event.AuthenticationPasswordSucceeded.Event
        public var data: WorkOS.Event.AuthenticationPasswordSucceeded.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AuthenticationPasswordSucceeded.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .authenticationPasswordSucceeded
        }

        private init(
            object: WorkOS.Event.AuthenticationPasswordSucceeded.Object,
            id: String,
            event: WorkOS.Event.AuthenticationPasswordSucceeded.Event,
            data: WorkOS.Event.AuthenticationPasswordSucceeded.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationRadarRiskDetected: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AuthenticationRadarRiskDetected.Object
        public var id: String
        public let event: WorkOS.Event.AuthenticationRadarRiskDetected.Event
        public var data: WorkOS.Event.AuthenticationRadarRiskDetected.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AuthenticationRadarRiskDetected.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .authenticationRadarRiskDetected
        }

        private init(
            object: WorkOS.Event.AuthenticationRadarRiskDetected.Object,
            id: String,
            event: WorkOS.Event.AuthenticationRadarRiskDetected.Event,
            data: WorkOS.Event.AuthenticationRadarRiskDetected.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationReauthenticationSucceeded: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AuthenticationReauthenticationSucceeded.Object
        public var id: String
        public let event: WorkOS.Event.AuthenticationReauthenticationSucceeded.Event
        public var data: WorkOS.Event.AuthenticationReauthenticationSucceeded.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AuthenticationReauthenticationSucceeded.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .authenticationReauthenticationSucceeded
        }

        private init(
            object: WorkOS.Event.AuthenticationReauthenticationSucceeded.Object,
            id: String,
            event: WorkOS.Event.AuthenticationReauthenticationSucceeded.Event,
            data: WorkOS.Event.AuthenticationReauthenticationSucceeded.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationSsoFailed: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AuthenticationSsoFailed.Object
        public var id: String
        public let event: WorkOS.Event.AuthenticationSsoFailed.Event
        public var data: WorkOS.Event.AuthenticationSsoFailed.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AuthenticationSsoFailed.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .authenticationSsoFailed
        }

        private init(
            object: WorkOS.Event.AuthenticationSsoFailed.Object,
            id: String,
            event: WorkOS.Event.AuthenticationSsoFailed.Event,
            data: WorkOS.Event.AuthenticationSsoFailed.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationSsoStarted: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AuthenticationSsoStarted.Object
        public var id: String
        public let event: WorkOS.Event.AuthenticationSsoStarted.Event
        public var data: WorkOS.Event.AuthenticationSsoStarted.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AuthenticationSsoStarted.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .authenticationSsoStarted
        }

        private init(
            object: WorkOS.Event.AuthenticationSsoStarted.Object,
            id: String,
            event: WorkOS.Event.AuthenticationSsoStarted.Event,
            data: WorkOS.Event.AuthenticationSsoStarted.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationSsoSucceeded: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AuthenticationSsoSucceeded.Object
        public var id: String
        public let event: WorkOS.Event.AuthenticationSsoSucceeded.Event
        public var data: WorkOS.Event.AuthenticationSsoSucceeded.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AuthenticationSsoSucceeded.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .authenticationSsoSucceeded
        }

        private init(
            object: WorkOS.Event.AuthenticationSsoSucceeded.Object,
            id: String,
            event: WorkOS.Event.AuthenticationSsoSucceeded.Event,
            data: WorkOS.Event.AuthenticationSsoSucceeded.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthenticationSsoTimedOut: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.AuthenticationSsoTimedOut.Object
        public var id: String
        public let event: WorkOS.Event.AuthenticationSsoTimedOut.Event
        public var data: WorkOS.Event.AuthenticationSsoTimedOut.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.AuthenticationSsoTimedOut.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .authenticationSsoTimedOut
        }

        private init(
            object: WorkOS.Event.AuthenticationSsoTimedOut.Object,
            id: String,
            event: WorkOS.Event.AuthenticationSsoTimedOut.Event,
            data: WorkOS.Event.AuthenticationSsoTimedOut.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionActivated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ConnectionActivated.Object
        public var id: String
        public let event: WorkOS.Event.ConnectionActivated.Event
        public var data: WorkOS.Event.ConnectionActivated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.ConnectionActivated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .connectionActivated
        }

        private init(
            object: WorkOS.Event.ConnectionActivated.Object,
            id: String,
            event: WorkOS.Event.ConnectionActivated.Event,
            data: WorkOS.Event.ConnectionActivated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionDeactivated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ConnectionDeactivated.Object
        public var id: String
        public let event: WorkOS.Event.ConnectionDeactivated.Event
        public var data: WorkOS.Event.ConnectionDeactivated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.ConnectionDeactivated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .connectionDeactivated
        }

        private init(
            object: WorkOS.Event.ConnectionDeactivated.Object,
            id: String,
            event: WorkOS.Event.ConnectionDeactivated.Event,
            data: WorkOS.Event.ConnectionDeactivated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionDeleted: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ConnectionDeleted.Object
        public var id: String
        public let event: WorkOS.Event.ConnectionDeleted.Event
        public var data: WorkOS.Event.ConnectionDeleted.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.ConnectionDeleted.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .connectionDeleted
        }

        private init(
            object: WorkOS.Event.ConnectionDeleted.Object,
            id: String,
            event: WorkOS.Event.ConnectionDeleted.Event,
            data: WorkOS.Event.ConnectionDeleted.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionSamlCertificateRenewalRequired: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ConnectionSamlCertificateRenewalRequired.Object
        public var id: String
        public let event: WorkOS.Event.ConnectionSamlCertificateRenewalRequired.Event
        public var data: WorkOS.Event.ConnectionSamlCertificateRenewalRequired.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.ConnectionSamlCertificateRenewalRequired.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .connectionSamlCertificateRenewalRequired
        }

        private init(
            object: WorkOS.Event.ConnectionSamlCertificateRenewalRequired.Object,
            id: String,
            event: WorkOS.Event.ConnectionSamlCertificateRenewalRequired.Event,
            data: WorkOS.Event.ConnectionSamlCertificateRenewalRequired.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionSamlCertificateRenewed: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ConnectionSamlCertificateRenewed.Object
        public var id: String
        public let event: WorkOS.Event.ConnectionSamlCertificateRenewed.Event
        public var data: WorkOS.Event.ConnectionSamlCertificateRenewed.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.ConnectionSamlCertificateRenewed.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .connectionSamlCertificateRenewed
        }

        private init(
            object: WorkOS.Event.ConnectionSamlCertificateRenewed.Object,
            id: String,
            event: WorkOS.Event.ConnectionSamlCertificateRenewed.Event,
            data: WorkOS.Event.ConnectionSamlCertificateRenewed.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionSamlCertificateReplaced: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ConnectionSamlCertificateReplaced.Object
        public var id: String
        public let event: WorkOS.Event.ConnectionSamlCertificateReplaced.Event
        public var data: WorkOS.Event.ConnectionSamlCertificateReplaced.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.ConnectionSamlCertificateReplaced.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .connectionSamlCertificateReplaced
        }

        private init(
            object: WorkOS.Event.ConnectionSamlCertificateReplaced.Object,
            id: String,
            event: WorkOS.Event.ConnectionSamlCertificateReplaced.Event,
            data: WorkOS.Event.ConnectionSamlCertificateReplaced.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ConnectionSamlCertificateRetired: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ConnectionSamlCertificateRetired.Object
        public var id: String
        public let event: WorkOS.Event.ConnectionSamlCertificateRetired.Event
        public var data: WorkOS.Event.ConnectionSamlCertificateRetired.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.ConnectionSamlCertificateRetired.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .connectionSamlCertificateRetired
        }

        private init(
            object: WorkOS.Event.ConnectionSamlCertificateRetired.Object,
            id: String,
            event: WorkOS.Event.ConnectionSamlCertificateRetired.Event,
            data: WorkOS.Event.ConnectionSamlCertificateRetired.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DsyncActivated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.DsyncActivated.Object
        public var id: String
        public let event: WorkOS.Event.DsyncActivated.Event
        public var data: WorkOS.Event.DsyncActivated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.DsyncActivated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .dsyncActivated
        }

        private init(
            object: WorkOS.Event.DsyncActivated.Object,
            id: String,
            event: WorkOS.Event.DsyncActivated.Event,
            data: WorkOS.Event.DsyncActivated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DsyncDeleted: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.DsyncDeleted.Object
        public var id: String
        public let event: WorkOS.Event.DsyncDeleted.Event
        public var data: WorkOS.Event.DsyncDeleted.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.DsyncDeleted.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .dsyncDeleted
        }

        private init(
            object: WorkOS.Event.DsyncDeleted.Object,
            id: String,
            event: WorkOS.Event.DsyncDeleted.Event,
            data: WorkOS.Event.DsyncDeleted.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DsyncGroupCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.DsyncGroupCreated.Object
        public var id: String
        public let event: WorkOS.Event.DsyncGroupCreated.Event
        public var data: WorkOS.DirectoryGroup
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.DirectoryGroup, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .dsyncGroupCreated
        }

        private init(
            object: WorkOS.Event.DsyncGroupCreated.Object,
            id: String,
            event: WorkOS.Event.DsyncGroupCreated.Event,
            data: WorkOS.DirectoryGroup,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DsyncGroupDeleted: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.DsyncGroupDeleted.Object
        public var id: String
        public let event: WorkOS.Event.DsyncGroupDeleted.Event
        public var data: WorkOS.DirectoryGroup
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.DirectoryGroup, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .dsyncGroupDeleted
        }

        private init(
            object: WorkOS.Event.DsyncGroupDeleted.Object,
            id: String,
            event: WorkOS.Event.DsyncGroupDeleted.Event,
            data: WorkOS.DirectoryGroup,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DsyncGroupUpdated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.DsyncGroupUpdated.Object
        public var id: String
        public let event: WorkOS.Event.DsyncGroupUpdated.Event
        public var data: WorkOS.Event.DsyncGroupUpdated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.DsyncGroupUpdated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .dsyncGroupUpdated
        }

        private init(
            object: WorkOS.Event.DsyncGroupUpdated.Object,
            id: String,
            event: WorkOS.Event.DsyncGroupUpdated.Event,
            data: WorkOS.Event.DsyncGroupUpdated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DsyncTokenCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.DsyncTokenCreated.Object
        public var id: String
        public let event: WorkOS.Event.DsyncTokenCreated.Event
        public var data: WorkOS.Event.DsyncTokenCreated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.DsyncTokenCreated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .dsyncTokenCreated
        }

        private init(
            object: WorkOS.Event.DsyncTokenCreated.Object,
            id: String,
            event: WorkOS.Event.DsyncTokenCreated.Event,
            data: WorkOS.Event.DsyncTokenCreated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DsyncTokenRevoked: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.DsyncTokenRevoked.Object
        public var id: String
        public let event: WorkOS.Event.DsyncTokenRevoked.Event
        public var data: WorkOS.Event.DsyncTokenRevoked.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.DsyncTokenRevoked.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .dsyncTokenRevoked
        }

        private init(
            object: WorkOS.Event.DsyncTokenRevoked.Object,
            id: String,
            event: WorkOS.Event.DsyncTokenRevoked.Event,
            data: WorkOS.Event.DsyncTokenRevoked.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DsyncGroupUserAdded: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.DsyncGroupUserAdded.Object
        public var id: String
        public let event: WorkOS.Event.DsyncGroupUserAdded.Event
        public var data: WorkOS.Event.DsyncGroupUserAdded.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        @inline(never)
        public init(id: String, data: WorkOS.Event.DsyncGroupUserAdded.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .dsyncGroupUserAdded
        }

        private init(
            object: WorkOS.Event.DsyncGroupUserAdded.Object,
            id: String,
            event: WorkOS.Event.DsyncGroupUserAdded.Event,
            data: WorkOS.Event.DsyncGroupUserAdded.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DsyncUserCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.DsyncUserCreated.Object
        public var id: String
        public let event: WorkOS.Event.DsyncUserCreated.Event
        public var data: WorkOS.DirectoryUser
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.DirectoryUser, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .dsyncUserCreated
        }

        private init(
            object: WorkOS.Event.DsyncUserCreated.Object,
            id: String,
            event: WorkOS.Event.DsyncUserCreated.Event,
            data: WorkOS.DirectoryUser,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DsyncUserDeleted: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.DsyncUserDeleted.Object
        public var id: String
        public let event: WorkOS.Event.DsyncUserDeleted.Event
        public var data: WorkOS.DirectoryUser
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.DirectoryUser, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .dsyncUserDeleted
        }

        private init(
            object: WorkOS.Event.DsyncUserDeleted.Object,
            id: String,
            event: WorkOS.Event.DsyncUserDeleted.Event,
            data: WorkOS.DirectoryUser,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DsyncGroupUserRemoved: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.DsyncGroupUserRemoved.Object
        public var id: String
        public let event: WorkOS.Event.DsyncGroupUserRemoved.Event
        public var data: WorkOS.Event.DsyncGroupUserRemoved.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        @inline(never)
        public init(id: String, data: WorkOS.Event.DsyncGroupUserRemoved.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .dsyncGroupUserRemoved
        }

        private init(
            object: WorkOS.Event.DsyncGroupUserRemoved.Object,
            id: String,
            event: WorkOS.Event.DsyncGroupUserRemoved.Event,
            data: WorkOS.Event.DsyncGroupUserRemoved.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DsyncUserUpdated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.DsyncUserUpdated.Object
        public var id: String
        public let event: WorkOS.Event.DsyncUserUpdated.Event
        public var data: WorkOS.Event.DsyncUserUpdated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.DsyncUserUpdated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .dsyncUserUpdated
        }

        private init(
            object: WorkOS.Event.DsyncUserUpdated.Object,
            id: String,
            event: WorkOS.Event.DsyncUserUpdated.Event,
            data: WorkOS.Event.DsyncUserUpdated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EmailVerificationCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.EmailVerificationCreated.Object
        public var id: String
        public let event: WorkOS.Event.EmailVerificationCreated.Event
        public var data: WorkOS.Event.EmailVerificationCreated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.EmailVerificationCreated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .emailVerificationCreated
        }

        private init(
            object: WorkOS.Event.EmailVerificationCreated.Object,
            id: String,
            event: WorkOS.Event.EmailVerificationCreated.Event,
            data: WorkOS.Event.EmailVerificationCreated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlagsFlagCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.FeatureFlagsFlagCreated.Object
        public var id: String
        public let event: WorkOS.Event.FeatureFlagsFlagCreated.Event
        public var data: WorkOS.Event.FeatureFlagsFlagCreated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.Event.FeatureFlagsFlagCreated.Context

        public init(id: String, data: WorkOS.Event.FeatureFlagsFlagCreated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.Event.FeatureFlagsFlagCreated.Context) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .featureFlagsFlagCreated
        }

        private init(
            object: WorkOS.Event.FeatureFlagsFlagCreated.Object,
            id: String,
            event: WorkOS.Event.FeatureFlagsFlagCreated.Event,
            data: WorkOS.Event.FeatureFlagsFlagCreated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.Event.FeatureFlagsFlagCreated.Context
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlagsFlagDeleted: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.FeatureFlagsFlagDeleted.Object
        public var id: String
        public let event: WorkOS.Event.FeatureFlagsFlagDeleted.Event
        public var data: WorkOS.Event.FeatureFlagsFlagDeleted.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.Event.FeatureFlagsFlagDeleted.Context

        public init(id: String, data: WorkOS.Event.FeatureFlagsFlagDeleted.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.Event.FeatureFlagsFlagDeleted.Context) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .featureFlagsFlagDeleted
        }

        private init(
            object: WorkOS.Event.FeatureFlagsFlagDeleted.Object,
            id: String,
            event: WorkOS.Event.FeatureFlagsFlagDeleted.Event,
            data: WorkOS.Event.FeatureFlagsFlagDeleted.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.Event.FeatureFlagsFlagDeleted.Context
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlagsFlagRuleCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.FeatureFlagsFlagRuleCreated.Object
        public var id: String
        public let event: WorkOS.Event.FeatureFlagsFlagRuleCreated.Event
        public var data: WorkOS.FlagRule
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.Event.FeatureFlagsFlagRuleCreated.Context

        public init(id: String, data: WorkOS.FlagRule, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.Event.FeatureFlagsFlagRuleCreated.Context) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .featureFlagsFlagRuleCreated
        }

        private init(
            object: WorkOS.Event.FeatureFlagsFlagRuleCreated.Object,
            id: String,
            event: WorkOS.Event.FeatureFlagsFlagRuleCreated.Event,
            data: WorkOS.FlagRule,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.Event.FeatureFlagsFlagRuleCreated.Context
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlagsFlagRuleDeleted: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.FeatureFlagsFlagRuleDeleted.Object
        public var id: String
        public let event: WorkOS.Event.FeatureFlagsFlagRuleDeleted.Event
        public var data: WorkOS.FlagRule
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.Event.FeatureFlagsFlagRuleDeleted.Context

        public init(id: String, data: WorkOS.FlagRule, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.Event.FeatureFlagsFlagRuleDeleted.Context) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .featureFlagsFlagRuleDeleted
        }

        private init(
            object: WorkOS.Event.FeatureFlagsFlagRuleDeleted.Object,
            id: String,
            event: WorkOS.Event.FeatureFlagsFlagRuleDeleted.Event,
            data: WorkOS.FlagRule,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.Event.FeatureFlagsFlagRuleDeleted.Context
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlagsFlagRuleUpdated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.FeatureFlagsFlagRuleUpdated.Object
        public var id: String
        public let event: WorkOS.Event.FeatureFlagsFlagRuleUpdated.Event
        public var data: WorkOS.FlagRule
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.Event.FeatureFlagsFlagRuleUpdated.Context

        public init(id: String, data: WorkOS.FlagRule, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.Event.FeatureFlagsFlagRuleUpdated.Context) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .featureFlagsFlagRuleUpdated
        }

        private init(
            object: WorkOS.Event.FeatureFlagsFlagRuleUpdated.Object,
            id: String,
            event: WorkOS.Event.FeatureFlagsFlagRuleUpdated.Event,
            data: WorkOS.FlagRule,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.Event.FeatureFlagsFlagRuleUpdated.Context
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlagsFlagUpdated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.FeatureFlagsFlagUpdated.Object
        public var id: String
        public let event: WorkOS.Event.FeatureFlagsFlagUpdated.Event
        public var data: WorkOS.Event.FeatureFlagsFlagUpdated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.Event.FeatureFlagsFlagUpdated.Context

        public init(id: String, data: WorkOS.Event.FeatureFlagsFlagUpdated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.Event.FeatureFlagsFlagUpdated.Context) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .featureFlagsFlagUpdated
        }

        private init(
            object: WorkOS.Event.FeatureFlagsFlagUpdated.Object,
            id: String,
            event: WorkOS.Event.FeatureFlagsFlagUpdated.Event,
            data: WorkOS.Event.FeatureFlagsFlagUpdated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.Event.FeatureFlagsFlagUpdated.Context
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.FlagCreated.Object
        public var id: String
        public let event: WorkOS.Event.FlagCreated.Event
        public var data: WorkOS.Event.FlagCreated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.Event.FlagCreated.Context

        public init(id: String, data: WorkOS.Event.FlagCreated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.Event.FlagCreated.Context) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .flagCreated
        }

        private init(
            object: WorkOS.Event.FlagCreated.Object,
            id: String,
            event: WorkOS.Event.FlagCreated.Event,
            data: WorkOS.Event.FlagCreated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.Event.FlagCreated.Context
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagDeleted: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.FlagDeleted.Object
        public var id: String
        public let event: WorkOS.Event.FlagDeleted.Event
        public var data: WorkOS.Event.FlagDeleted.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.Event.FlagDeleted.Context

        public init(id: String, data: WorkOS.Event.FlagDeleted.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.Event.FlagDeleted.Context) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .flagDeleted
        }

        private init(
            object: WorkOS.Event.FlagDeleted.Object,
            id: String,
            event: WorkOS.Event.FlagDeleted.Event,
            data: WorkOS.Event.FlagDeleted.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.Event.FlagDeleted.Context
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagRuleUpdated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.FlagRuleUpdated.Object
        public var id: String
        public let event: WorkOS.Event.FlagRuleUpdated.Event
        public var data: WorkOS.Event.FlagRuleUpdated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.Event.FlagRuleUpdated.Context

        public init(id: String, data: WorkOS.Event.FlagRuleUpdated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.Event.FlagRuleUpdated.Context) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .flagRuleUpdated
        }

        private init(
            object: WorkOS.Event.FlagRuleUpdated.Object,
            id: String,
            event: WorkOS.Event.FlagRuleUpdated.Event,
            data: WorkOS.Event.FlagRuleUpdated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.Event.FlagRuleUpdated.Context
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlagsFlagTargetCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.FeatureFlagsFlagTargetCreated.Object
        public var id: String
        public let event: WorkOS.Event.FeatureFlagsFlagTargetCreated.Event
        public var data: WorkOS.FlagTarget
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.Event.FeatureFlagsFlagTargetCreated.Context

        public init(id: String, data: WorkOS.FlagTarget, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.Event.FeatureFlagsFlagTargetCreated.Context) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .featureFlagsFlagTargetCreated
        }

        private init(
            object: WorkOS.Event.FeatureFlagsFlagTargetCreated.Object,
            id: String,
            event: WorkOS.Event.FeatureFlagsFlagTargetCreated.Event,
            data: WorkOS.FlagTarget,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.Event.FeatureFlagsFlagTargetCreated.Context
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FeatureFlagsFlagTargetDeleted: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.FeatureFlagsFlagTargetDeleted.Object
        public var id: String
        public let event: WorkOS.Event.FeatureFlagsFlagTargetDeleted.Event
        public var data: WorkOS.FlagTarget
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.Event.FeatureFlagsFlagTargetDeleted.Context

        public init(id: String, data: WorkOS.FlagTarget, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.Event.FeatureFlagsFlagTargetDeleted.Context) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .featureFlagsFlagTargetDeleted
        }

        private init(
            object: WorkOS.Event.FeatureFlagsFlagTargetDeleted.Object,
            id: String,
            event: WorkOS.Event.FeatureFlagsFlagTargetDeleted.Event,
            data: WorkOS.FlagTarget,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.Event.FeatureFlagsFlagTargetDeleted.Context
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlagUpdated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.FlagUpdated.Object
        public var id: String
        public let event: WorkOS.Event.FlagUpdated.Event
        public var data: WorkOS.Event.FlagUpdated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.Event.FlagUpdated.Context

        public init(id: String, data: WorkOS.Event.FlagUpdated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.Event.FlagUpdated.Context) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .flagUpdated
        }

        private init(
            object: WorkOS.Event.FlagUpdated.Object,
            id: String,
            event: WorkOS.Event.FlagUpdated.Event,
            data: WorkOS.Event.FlagUpdated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.Event.FlagUpdated.Context
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.GroupCreated.Object
        public var id: String
        public let event: WorkOS.Event.GroupCreated.Event
        public var data: WorkOS.Group
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Group, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .groupCreated
        }

        private init(
            object: WorkOS.Event.GroupCreated.Object,
            id: String,
            event: WorkOS.Event.GroupCreated.Event,
            data: WorkOS.Group,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupDeleted: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.GroupDeleted.Object
        public var id: String
        public let event: WorkOS.Event.GroupDeleted.Event
        public var data: WorkOS.Group
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Group, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .groupDeleted
        }

        private init(
            object: WorkOS.Event.GroupDeleted.Object,
            id: String,
            event: WorkOS.Event.GroupDeleted.Event,
            data: WorkOS.Group,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupMemberAdded: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.GroupMemberAdded.Object
        public var id: String
        public let event: WorkOS.Event.GroupMemberAdded.Event
        public var data: WorkOS.Event.GroupMemberAdded.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.GroupMemberAdded.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .groupMemberAdded
        }

        private init(
            object: WorkOS.Event.GroupMemberAdded.Object,
            id: String,
            event: WorkOS.Event.GroupMemberAdded.Event,
            data: WorkOS.Event.GroupMemberAdded.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupMemberRemoved: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.GroupMemberRemoved.Object
        public var id: String
        public let event: WorkOS.Event.GroupMemberRemoved.Event
        public var data: WorkOS.Event.GroupMemberRemoved.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.GroupMemberRemoved.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .groupMemberRemoved
        }

        private init(
            object: WorkOS.Event.GroupMemberRemoved.Object,
            id: String,
            event: WorkOS.Event.GroupMemberRemoved.Event,
            data: WorkOS.Event.GroupMemberRemoved.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GroupUpdated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.GroupUpdated.Object
        public var id: String
        public let event: WorkOS.Event.GroupUpdated.Event
        public var data: WorkOS.Group
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Group, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .groupUpdated
        }

        private init(
            object: WorkOS.Event.GroupUpdated.Object,
            id: String,
            event: WorkOS.Event.GroupUpdated.Event,
            data: WorkOS.Group,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvitationAccepted: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.InvitationAccepted.Object
        public var id: String
        public let event: WorkOS.Event.InvitationAccepted.Event
        public var data: WorkOS.Event.InvitationAccepted.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.InvitationAccepted.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .invitationAccepted
        }

        private init(
            object: WorkOS.Event.InvitationAccepted.Object,
            id: String,
            event: WorkOS.Event.InvitationAccepted.Event,
            data: WorkOS.Event.InvitationAccepted.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvitationCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.InvitationCreated.Object
        public var id: String
        public let event: WorkOS.Event.InvitationCreated.Event
        public var data: WorkOS.Event.InvitationCreated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.InvitationCreated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .invitationCreated
        }

        private init(
            object: WorkOS.Event.InvitationCreated.Object,
            id: String,
            event: WorkOS.Event.InvitationCreated.Event,
            data: WorkOS.Event.InvitationCreated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvitationResent: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.InvitationResent.Object
        public var id: String
        public let event: WorkOS.Event.InvitationResent.Event
        public var data: WorkOS.Event.InvitationResent.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.InvitationResent.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .invitationResent
        }

        private init(
            object: WorkOS.Event.InvitationResent.Object,
            id: String,
            event: WorkOS.Event.InvitationResent.Event,
            data: WorkOS.Event.InvitationResent.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct InvitationRevoked: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.InvitationRevoked.Object
        public var id: String
        public let event: WorkOS.Event.InvitationRevoked.Event
        public var data: WorkOS.Event.InvitationRevoked.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.InvitationRevoked.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .invitationRevoked
        }

        private init(
            object: WorkOS.Event.InvitationRevoked.Object,
            id: String,
            event: WorkOS.Event.InvitationRevoked.Event,
            data: WorkOS.Event.InvitationRevoked.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuerTrustCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.IssuerTrustCreated.Object
        public var id: String
        public let event: WorkOS.Event.IssuerTrustCreated.Event
        public var data: WorkOS.IssuerTrust
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.IssuerTrust, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .issuerTrustCreated
        }

        private init(
            object: WorkOS.Event.IssuerTrustCreated.Object,
            id: String,
            event: WorkOS.Event.IssuerTrustCreated.Event,
            data: WorkOS.IssuerTrust,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuerTrustDeleted: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.IssuerTrustDeleted.Object
        public var id: String
        public let event: WorkOS.Event.IssuerTrustDeleted.Event
        public var data: WorkOS.IssuerTrust
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.IssuerTrust, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .issuerTrustDeleted
        }

        private init(
            object: WorkOS.Event.IssuerTrustDeleted.Object,
            id: String,
            event: WorkOS.Event.IssuerTrustDeleted.Event,
            data: WorkOS.IssuerTrust,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssuerTrustUpdated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.IssuerTrustUpdated.Object
        public var id: String
        public let event: WorkOS.Event.IssuerTrustUpdated.Event
        public var data: WorkOS.IssuerTrust
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.IssuerTrust, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .issuerTrustUpdated
        }

        private init(
            object: WorkOS.Event.IssuerTrustUpdated.Object,
            id: String,
            event: WorkOS.Event.IssuerTrustUpdated.Event,
            data: WorkOS.IssuerTrust,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MagicAuthCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.MagicAuthCreated.Object
        public var id: String
        public let event: WorkOS.Event.MagicAuthCreated.Event
        public var data: WorkOS.Event.MagicAuthCreated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.MagicAuthCreated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .magicAuthCreated
        }

        private init(
            object: WorkOS.Event.MagicAuthCreated.Object,
            id: String,
            event: WorkOS.Event.MagicAuthCreated.Event,
            data: WorkOS.Event.MagicAuthCreated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.OrganizationCreated.Object
        public var id: String
        public let event: WorkOS.Event.OrganizationCreated.Event
        public var data: WorkOS.Event.OrganizationCreated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.OrganizationCreated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .organizationCreated
        }

        private init(
            object: WorkOS.Event.OrganizationCreated.Object,
            id: String,
            event: WorkOS.Event.OrganizationCreated.Event,
            data: WorkOS.Event.OrganizationCreated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationDeleted: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.OrganizationDeleted.Object
        public var id: String
        public let event: WorkOS.Event.OrganizationDeleted.Event
        public var data: WorkOS.Event.OrganizationDeleted.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.OrganizationDeleted.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .organizationDeleted
        }

        private init(
            object: WorkOS.Event.OrganizationDeleted.Object,
            id: String,
            event: WorkOS.Event.OrganizationDeleted.Event,
            data: WorkOS.Event.OrganizationDeleted.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationDomainCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.OrganizationDomainCreated.Object
        public var id: String
        public let event: WorkOS.Event.OrganizationDomainCreated.Event
        public var data: WorkOS.Event.OrganizationDomainCreated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.OrganizationDomainCreated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .organizationDomainCreated
        }

        private init(
            object: WorkOS.Event.OrganizationDomainCreated.Object,
            id: String,
            event: WorkOS.Event.OrganizationDomainCreated.Event,
            data: WorkOS.Event.OrganizationDomainCreated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationDomainDeleted: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.OrganizationDomainDeleted.Object
        public var id: String
        public let event: WorkOS.Event.OrganizationDomainDeleted.Event
        public var data: WorkOS.Event.OrganizationDomainDeleted.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.OrganizationDomainDeleted.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .organizationDomainDeleted
        }

        private init(
            object: WorkOS.Event.OrganizationDomainDeleted.Object,
            id: String,
            event: WorkOS.Event.OrganizationDomainDeleted.Event,
            data: WorkOS.Event.OrganizationDomainDeleted.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationDomainUpdated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.OrganizationDomainUpdated.Object
        public var id: String
        public let event: WorkOS.Event.OrganizationDomainUpdated.Event
        public var data: WorkOS.Event.OrganizationDomainUpdated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.OrganizationDomainUpdated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .organizationDomainUpdated
        }

        private init(
            object: WorkOS.Event.OrganizationDomainUpdated.Object,
            id: String,
            event: WorkOS.Event.OrganizationDomainUpdated.Event,
            data: WorkOS.Event.OrganizationDomainUpdated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationDomainVerificationFailed: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.OrganizationDomainVerificationFailed.Object
        public var id: String
        public let event: WorkOS.Event.OrganizationDomainVerificationFailed.Event
        public var data: WorkOS.Event.OrganizationDomainVerificationFailed.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.OrganizationDomainVerificationFailed.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .organizationDomainVerificationFailed
        }

        private init(
            object: WorkOS.Event.OrganizationDomainVerificationFailed.Object,
            id: String,
            event: WorkOS.Event.OrganizationDomainVerificationFailed.Event,
            data: WorkOS.Event.OrganizationDomainVerificationFailed.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationDomainVerified: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.OrganizationDomainVerified.Object
        public var id: String
        public let event: WorkOS.Event.OrganizationDomainVerified.Event
        public var data: WorkOS.Event.OrganizationDomainVerified.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.OrganizationDomainVerified.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .organizationDomainVerified
        }

        private init(
            object: WorkOS.Event.OrganizationDomainVerified.Object,
            id: String,
            event: WorkOS.Event.OrganizationDomainVerified.Event,
            data: WorkOS.Event.OrganizationDomainVerified.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationMembershipCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.OrganizationMembershipCreated.Object
        public var id: String
        public let event: WorkOS.Event.OrganizationMembershipCreated.Event
        public var data: WorkOS.Event.OrganizationMembershipCreated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.OrganizationMembershipCreated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .organizationMembershipCreated
        }

        private init(
            object: WorkOS.Event.OrganizationMembershipCreated.Object,
            id: String,
            event: WorkOS.Event.OrganizationMembershipCreated.Event,
            data: WorkOS.Event.OrganizationMembershipCreated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationMembershipDeleted: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.OrganizationMembershipDeleted.Object
        public var id: String
        public let event: WorkOS.Event.OrganizationMembershipDeleted.Event
        public var data: WorkOS.Event.OrganizationMembershipDeleted.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.OrganizationMembershipDeleted.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .organizationMembershipDeleted
        }

        private init(
            object: WorkOS.Event.OrganizationMembershipDeleted.Object,
            id: String,
            event: WorkOS.Event.OrganizationMembershipDeleted.Event,
            data: WorkOS.Event.OrganizationMembershipDeleted.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationMembershipUpdated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.OrganizationMembershipUpdated.Object
        public var id: String
        public let event: WorkOS.Event.OrganizationMembershipUpdated.Event
        public var data: WorkOS.Event.OrganizationMembershipUpdated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.OrganizationMembershipUpdated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .organizationMembershipUpdated
        }

        private init(
            object: WorkOS.Event.OrganizationMembershipUpdated.Object,
            id: String,
            event: WorkOS.Event.OrganizationMembershipUpdated.Event,
            data: WorkOS.Event.OrganizationMembershipUpdated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationRoleCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.OrganizationRoleCreated.Object
        public var id: String
        public let event: WorkOS.Event.OrganizationRoleCreated.Event
        public var data: WorkOS.Event.OrganizationRoleCreated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.OrganizationRoleCreated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .organizationRoleCreated
        }

        private init(
            object: WorkOS.Event.OrganizationRoleCreated.Object,
            id: String,
            event: WorkOS.Event.OrganizationRoleCreated.Event,
            data: WorkOS.Event.OrganizationRoleCreated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationRoleDeleted: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.OrganizationRoleDeleted.Object
        public var id: String
        public let event: WorkOS.Event.OrganizationRoleDeleted.Event
        public var data: WorkOS.Event.OrganizationRoleDeleted.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.OrganizationRoleDeleted.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .organizationRoleDeleted
        }

        private init(
            object: WorkOS.Event.OrganizationRoleDeleted.Object,
            id: String,
            event: WorkOS.Event.OrganizationRoleDeleted.Event,
            data: WorkOS.Event.OrganizationRoleDeleted.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationRoleUpdated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.OrganizationRoleUpdated.Object
        public var id: String
        public let event: WorkOS.Event.OrganizationRoleUpdated.Event
        public var data: WorkOS.Event.OrganizationRoleUpdated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.OrganizationRoleUpdated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .organizationRoleUpdated
        }

        private init(
            object: WorkOS.Event.OrganizationRoleUpdated.Object,
            id: String,
            event: WorkOS.Event.OrganizationRoleUpdated.Event,
            data: WorkOS.Event.OrganizationRoleUpdated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationUpdated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.OrganizationUpdated.Object
        public var id: String
        public let event: WorkOS.Event.OrganizationUpdated.Event
        public var data: WorkOS.Event.OrganizationUpdated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.OrganizationUpdated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .organizationUpdated
        }

        private init(
            object: WorkOS.Event.OrganizationUpdated.Object,
            id: String,
            event: WorkOS.Event.OrganizationUpdated.Event,
            data: WorkOS.Event.OrganizationUpdated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordResetCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.PasswordResetCreated.Object
        public var id: String
        public let event: WorkOS.Event.PasswordResetCreated.Event
        public var data: WorkOS.Event.PasswordResetCreated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.PasswordResetCreated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .passwordResetCreated
        }

        private init(
            object: WorkOS.Event.PasswordResetCreated.Object,
            id: String,
            event: WorkOS.Event.PasswordResetCreated.Event,
            data: WorkOS.Event.PasswordResetCreated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PasswordResetSucceeded: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.PasswordResetSucceeded.Object
        public var id: String
        public let event: WorkOS.Event.PasswordResetSucceeded.Event
        public var data: WorkOS.Event.PasswordResetSucceeded.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.PasswordResetSucceeded.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .passwordResetSucceeded
        }

        private init(
            object: WorkOS.Event.PasswordResetSucceeded.Object,
            id: String,
            event: WorkOS.Event.PasswordResetSucceeded.Event,
            data: WorkOS.Event.PasswordResetSucceeded.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PermissionCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.PermissionCreated.Object
        public var id: String
        public let event: WorkOS.Event.PermissionCreated.Event
        public var data: WorkOS.Event.PermissionCreated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.PermissionCreated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .permissionCreated
        }

        private init(
            object: WorkOS.Event.PermissionCreated.Object,
            id: String,
            event: WorkOS.Event.PermissionCreated.Event,
            data: WorkOS.Event.PermissionCreated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PermissionDeleted: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.PermissionDeleted.Object
        public var id: String
        public let event: WorkOS.Event.PermissionDeleted.Event
        public var data: WorkOS.Event.PermissionDeleted.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.PermissionDeleted.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .permissionDeleted
        }

        private init(
            object: WorkOS.Event.PermissionDeleted.Object,
            id: String,
            event: WorkOS.Event.PermissionDeleted.Event,
            data: WorkOS.Event.PermissionDeleted.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PermissionUpdated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.PermissionUpdated.Object
        public var id: String
        public let event: WorkOS.Event.PermissionUpdated.Event
        public var data: WorkOS.Event.PermissionUpdated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.PermissionUpdated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .permissionUpdated
        }

        private init(
            object: WorkOS.Event.PermissionUpdated.Object,
            id: String,
            event: WorkOS.Event.PermissionUpdated.Event,
            data: WorkOS.Event.PermissionUpdated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PipesAccountConnectionAddFailed: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.PipesAccountConnectionAddFailed.Object
        public var id: String
        public let event: WorkOS.Event.PipesAccountConnectionAddFailed.Event
        public var data: WorkOS.Event.PipesAccountConnectionAddFailed.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.PipesAccountConnectionAddFailed.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .pipesAccountConnectionAddFailed
        }

        private init(
            object: WorkOS.Event.PipesAccountConnectionAddFailed.Object,
            id: String,
            event: WorkOS.Event.PipesAccountConnectionAddFailed.Event,
            data: WorkOS.Event.PipesAccountConnectionAddFailed.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PipesAccountConnectionConnected: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.PipesAccountConnectionConnected.Object
        public var id: String
        public let event: WorkOS.Event.PipesAccountConnectionConnected.Event
        public var data: WorkOS.PipesConnectedAccount
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.PipesConnectedAccount, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .pipesAccountConnectionConnected
        }

        private init(
            object: WorkOS.Event.PipesAccountConnectionConnected.Object,
            id: String,
            event: WorkOS.Event.PipesAccountConnectionConnected.Event,
            data: WorkOS.PipesConnectedAccount,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PipesAccountConnectionConnectionFailed: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.PipesAccountConnectionConnectionFailed.Object
        public var id: String
        public let event: WorkOS.Event.PipesAccountConnectionConnectionFailed.Event
        public var data: WorkOS.Event.PipesAccountConnectionConnectionFailed.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.PipesAccountConnectionConnectionFailed.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .pipesAccountConnectionConnectionFailed
        }

        private init(
            object: WorkOS.Event.PipesAccountConnectionConnectionFailed.Object,
            id: String,
            event: WorkOS.Event.PipesAccountConnectionConnectionFailed.Event,
            data: WorkOS.Event.PipesAccountConnectionConnectionFailed.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PipesAccountConnectionDisconnected: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.PipesAccountConnectionDisconnected.Object
        public var id: String
        public let event: WorkOS.Event.PipesAccountConnectionDisconnected.Event
        public var data: WorkOS.PipesConnectedAccount
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.PipesConnectedAccount, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .pipesAccountConnectionDisconnected
        }

        private init(
            object: WorkOS.Event.PipesAccountConnectionDisconnected.Object,
            id: String,
            event: WorkOS.Event.PipesAccountConnectionDisconnected.Event,
            data: WorkOS.PipesConnectedAccount,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PipesAccountConnectionReauthorizationNeeded: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.PipesAccountConnectionReauthorizationNeeded.Object
        public var id: String
        public let event: WorkOS.Event.PipesAccountConnectionReauthorizationNeeded.Event
        public var data: WorkOS.PipesConnectedAccount
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.PipesConnectedAccount, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .pipesAccountConnectionReauthorizationNeeded
        }

        private init(
            object: WorkOS.Event.PipesAccountConnectionReauthorizationNeeded.Object,
            id: String,
            event: WorkOS.Event.PipesAccountConnectionReauthorizationNeeded.Event,
            data: WorkOS.PipesConnectedAccount,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PipesConnectedAccountConnected: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.PipesConnectedAccountConnected.Object
        public var id: String
        public let event: WorkOS.Event.PipesConnectedAccountConnected.Event
        public var data: WorkOS.PipesConnectedAccount
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.PipesConnectedAccount, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .pipesConnectedAccountConnected
        }

        private init(
            object: WorkOS.Event.PipesConnectedAccountConnected.Object,
            id: String,
            event: WorkOS.Event.PipesConnectedAccountConnected.Event,
            data: WorkOS.PipesConnectedAccount,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PipesConnectedAccountConnectionFailed: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.PipesConnectedAccountConnectionFailed.Object
        public var id: String
        public let event: WorkOS.Event.PipesConnectedAccountConnectionFailed.Event
        public var data: WorkOS.Event.PipesConnectedAccountConnectionFailed.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.PipesConnectedAccountConnectionFailed.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .pipesConnectedAccountConnectionFailed
        }

        private init(
            object: WorkOS.Event.PipesConnectedAccountConnectionFailed.Object,
            id: String,
            event: WorkOS.Event.PipesConnectedAccountConnectionFailed.Event,
            data: WorkOS.Event.PipesConnectedAccountConnectionFailed.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PipesConnectedAccountDisconnected: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.PipesConnectedAccountDisconnected.Object
        public var id: String
        public let event: WorkOS.Event.PipesConnectedAccountDisconnected.Event
        public var data: WorkOS.PipesConnectedAccount
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.PipesConnectedAccount, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .pipesConnectedAccountDisconnected
        }

        private init(
            object: WorkOS.Event.PipesConnectedAccountDisconnected.Object,
            id: String,
            event: WorkOS.Event.PipesConnectedAccountDisconnected.Event,
            data: WorkOS.PipesConnectedAccount,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PipesConnectedAccountReauthorizationNeeded: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.PipesConnectedAccountReauthorizationNeeded.Object
        public var id: String
        public let event: WorkOS.Event.PipesConnectedAccountReauthorizationNeeded.Event
        public var data: WorkOS.PipesConnectedAccount
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.PipesConnectedAccount, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .pipesConnectedAccountReauthorizationNeeded
        }

        private init(
            object: WorkOS.Event.PipesConnectedAccountReauthorizationNeeded.Object,
            id: String,
            event: WorkOS.Event.PipesConnectedAccountReauthorizationNeeded.Event,
            data: WorkOS.PipesConnectedAccount,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtectedResourceCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ProtectedResourceCreated.Object
        public var id: String
        public let event: WorkOS.Event.ProtectedResourceCreated.Event
        public var data: WorkOS.ProtectedResource
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.ProtectedResource, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .protectedResourceCreated
        }

        private init(
            object: WorkOS.Event.ProtectedResourceCreated.Object,
            id: String,
            event: WorkOS.Event.ProtectedResourceCreated.Event,
            data: WorkOS.ProtectedResource,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtectedResourceDeleted: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ProtectedResourceDeleted.Object
        public var id: String
        public let event: WorkOS.Event.ProtectedResourceDeleted.Event
        public var data: WorkOS.ProtectedResource
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.ProtectedResource, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .protectedResourceDeleted
        }

        private init(
            object: WorkOS.Event.ProtectedResourceDeleted.Object,
            id: String,
            event: WorkOS.Event.ProtectedResourceDeleted.Event,
            data: WorkOS.ProtectedResource,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProtectedResourceUpdated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ProtectedResourceUpdated.Object
        public var id: String
        public let event: WorkOS.Event.ProtectedResourceUpdated.Event
        public var data: WorkOS.ProtectedResource
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.ProtectedResource, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .protectedResourceUpdated
        }

        private init(
            object: WorkOS.Event.ProtectedResourceUpdated.Object,
            id: String,
            event: WorkOS.Event.ProtectedResourceUpdated.Event,
            data: WorkOS.ProtectedResource,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RadarChallengeCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.RadarChallengeCreated.Object
        public var id: String
        public let event: WorkOS.Event.RadarChallengeCreated.Event
        public var data: WorkOS.Event.RadarChallengeCreated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.RadarChallengeCreated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .radarChallengeCreated
        }

        private init(
            object: WorkOS.Event.RadarChallengeCreated.Object,
            id: String,
            event: WorkOS.Event.RadarChallengeCreated.Event,
            data: WorkOS.Event.RadarChallengeCreated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceExportCompleted: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ResourceExportCompleted.Object
        public var id: String
        public let event: WorkOS.Event.ResourceExportCompleted.Event
        public var data: WorkOS.Event.ResourceExportCompleted.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.ResourceExportCompleted.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .resourceExportCompleted
        }

        private init(
            object: WorkOS.Event.ResourceExportCompleted.Object,
            id: String,
            event: WorkOS.Event.ResourceExportCompleted.Event,
            data: WorkOS.Event.ResourceExportCompleted.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceExportCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ResourceExportCreated.Object
        public var id: String
        public let event: WorkOS.Event.ResourceExportCreated.Event
        public var data: WorkOS.Event.ResourceExportCreated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.ResourceExportCreated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .resourceExportCreated
        }

        private init(
            object: WorkOS.Event.ResourceExportCreated.Object,
            id: String,
            event: WorkOS.Event.ResourceExportCreated.Event,
            data: WorkOS.Event.ResourceExportCreated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceExportDownloaded: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ResourceExportDownloaded.Object
        public var id: String
        public let event: WorkOS.Event.ResourceExportDownloaded.Event
        public var data: WorkOS.Event.ResourceExportDownloaded.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.ResourceExportDownloaded.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .resourceExportDownloaded
        }

        private init(
            object: WorkOS.Event.ResourceExportDownloaded.Object,
            id: String,
            event: WorkOS.Event.ResourceExportDownloaded.Event,
            data: WorkOS.Event.ResourceExportDownloaded.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ResourceExportFailed: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.ResourceExportFailed.Object
        public var id: String
        public let event: WorkOS.Event.ResourceExportFailed.Event
        public var data: WorkOS.Event.ResourceExportFailed.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.ResourceExportFailed.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .resourceExportFailed
        }

        private init(
            object: WorkOS.Event.ResourceExportFailed.Object,
            id: String,
            event: WorkOS.Event.ResourceExportFailed.Event,
            data: WorkOS.Event.ResourceExportFailed.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.RoleCreated.Object
        public var id: String
        public let event: WorkOS.Event.RoleCreated.Event
        public var data: WorkOS.Event.RoleCreated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.RoleCreated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .roleCreated
        }

        private init(
            object: WorkOS.Event.RoleCreated.Object,
            id: String,
            event: WorkOS.Event.RoleCreated.Event,
            data: WorkOS.Event.RoleCreated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleDeleted: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.RoleDeleted.Object
        public var id: String
        public let event: WorkOS.Event.RoleDeleted.Event
        public var data: WorkOS.Event.RoleDeleted.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.RoleDeleted.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .roleDeleted
        }

        private init(
            object: WorkOS.Event.RoleDeleted.Object,
            id: String,
            event: WorkOS.Event.RoleDeleted.Event,
            data: WorkOS.Event.RoleDeleted.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RoleUpdated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.RoleUpdated.Object
        public var id: String
        public let event: WorkOS.Event.RoleUpdated.Event
        public var data: WorkOS.Event.RoleUpdated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.RoleUpdated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .roleUpdated
        }

        private init(
            object: WorkOS.Event.RoleUpdated.Object,
            id: String,
            event: WorkOS.Event.RoleUpdated.Event,
            data: WorkOS.Event.RoleUpdated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.SessionCreated.Object
        public var id: String
        public let event: WorkOS.Event.SessionCreated.Event
        public var data: WorkOS.Event.SessionCreated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.SessionCreated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .sessionCreated
        }

        private init(
            object: WorkOS.Event.SessionCreated.Object,
            id: String,
            event: WorkOS.Event.SessionCreated.Event,
            data: WorkOS.Event.SessionCreated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SessionRevoked: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.SessionRevoked.Object
        public var id: String
        public let event: WorkOS.Event.SessionRevoked.Event
        public var data: WorkOS.Event.SessionRevoked.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.SessionRevoked.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .sessionRevoked
        }

        private init(
            object: WorkOS.Event.SessionRevoked.Object,
            id: String,
            event: WorkOS.Event.SessionRevoked.Event,
            data: WorkOS.Event.SessionRevoked.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.UserCreated.Object
        public var id: String
        public let event: WorkOS.Event.UserCreated.Event
        public var data: WorkOS.User
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.User, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .userCreated
        }

        private init(
            object: WorkOS.Event.UserCreated.Object,
            id: String,
            event: WorkOS.Event.UserCreated.Event,
            data: WorkOS.User,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserDeleted: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.UserDeleted.Object
        public var id: String
        public let event: WorkOS.Event.UserDeleted.Event
        public var data: WorkOS.User
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.User, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .userDeleted
        }

        private init(
            object: WorkOS.Event.UserDeleted.Object,
            id: String,
            event: WorkOS.Event.UserDeleted.Event,
            data: WorkOS.User,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserUpdated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.UserUpdated.Object
        public var id: String
        public let event: WorkOS.Event.UserUpdated.Event
        public var data: WorkOS.User
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.User, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .userUpdated
        }

        private init(
            object: WorkOS.Event.UserUpdated.Object,
            id: String,
            event: WorkOS.Event.UserUpdated.Event,
            data: WorkOS.User,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultByokKeyDeleted: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.VaultByokKeyDeleted.Object
        public var id: String
        public let event: WorkOS.Event.VaultByokKeyDeleted.Event
        public var data: WorkOS.Event.VaultByokKeyDeleted.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.VaultByokKeyDeleted.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .vaultByokKeyDeleted
        }

        private init(
            object: WorkOS.Event.VaultByokKeyDeleted.Object,
            id: String,
            event: WorkOS.Event.VaultByokKeyDeleted.Event,
            data: WorkOS.Event.VaultByokKeyDeleted.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultByokKeyVerificationCompleted: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.VaultByokKeyVerificationCompleted.Object
        public var id: String
        public let event: WorkOS.Event.VaultByokKeyVerificationCompleted.Event
        public var data: WorkOS.Event.VaultByokKeyVerificationCompleted.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.VaultByokKeyVerificationCompleted.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .vaultByokKeyVerificationCompleted
        }

        private init(
            object: WorkOS.Event.VaultByokKeyVerificationCompleted.Object,
            id: String,
            event: WorkOS.Event.VaultByokKeyVerificationCompleted.Event,
            data: WorkOS.Event.VaultByokKeyVerificationCompleted.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultDataCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.VaultDataCreated.Object
        public var id: String
        public let event: WorkOS.Event.VaultDataCreated.Event
        public var data: WorkOS.Event.VaultDataCreated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.VaultDataCreated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .vaultDataCreated
        }

        private init(
            object: WorkOS.Event.VaultDataCreated.Object,
            id: String,
            event: WorkOS.Event.VaultDataCreated.Event,
            data: WorkOS.Event.VaultDataCreated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultDataDeleted: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.VaultDataDeleted.Object
        public var id: String
        public let event: WorkOS.Event.VaultDataDeleted.Event
        public var data: WorkOS.Event.VaultDataDeleted.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.VaultDataDeleted.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .vaultDataDeleted
        }

        private init(
            object: WorkOS.Event.VaultDataDeleted.Object,
            id: String,
            event: WorkOS.Event.VaultDataDeleted.Event,
            data: WorkOS.Event.VaultDataDeleted.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultDataRead: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.VaultDataRead.Object
        public var id: String
        public let event: WorkOS.Event.VaultDataRead.Event
        public var data: WorkOS.Event.VaultDataRead.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.VaultDataRead.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .vaultDataRead
        }

        private init(
            object: WorkOS.Event.VaultDataRead.Object,
            id: String,
            event: WorkOS.Event.VaultDataRead.Event,
            data: WorkOS.Event.VaultDataRead.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultDataUpdated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.VaultDataUpdated.Object
        public var id: String
        public let event: WorkOS.Event.VaultDataUpdated.Event
        public var data: WorkOS.Event.VaultDataUpdated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.VaultDataUpdated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .vaultDataUpdated
        }

        private init(
            object: WorkOS.Event.VaultDataUpdated.Object,
            id: String,
            event: WorkOS.Event.VaultDataUpdated.Event,
            data: WorkOS.Event.VaultDataUpdated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultDekDecrypted: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.VaultDekDecrypted.Object
        public var id: String
        public let event: WorkOS.Event.VaultDekDecrypted.Event
        public var data: WorkOS.Event.VaultDekDecrypted.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.VaultDekDecrypted.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .vaultDekDecrypted
        }

        private init(
            object: WorkOS.Event.VaultDekDecrypted.Object,
            id: String,
            event: WorkOS.Event.VaultDekDecrypted.Event,
            data: WorkOS.Event.VaultDekDecrypted.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultDekRead: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.VaultDekRead.Object
        public var id: String
        public let event: WorkOS.Event.VaultDekRead.Event
        public var data: WorkOS.Event.VaultDekRead.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.VaultDekRead.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .vaultDekRead
        }

        private init(
            object: WorkOS.Event.VaultDekRead.Object,
            id: String,
            event: WorkOS.Event.VaultDekRead.Event,
            data: WorkOS.Event.VaultDekRead.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultDekRekeyed: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.VaultDekRekeyed.Object
        public var id: String
        public let event: WorkOS.Event.VaultDekRekeyed.Event
        public var data: WorkOS.Event.VaultDekRekeyed.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.VaultDekRekeyed.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .vaultDekRekeyed
        }

        private init(
            object: WorkOS.Event.VaultDekRekeyed.Object,
            id: String,
            event: WorkOS.Event.VaultDekRekeyed.Event,
            data: WorkOS.Event.VaultDekRekeyed.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultKekCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.VaultKekCreated.Object
        public var id: String
        public let event: WorkOS.Event.VaultKekCreated.Event
        public var data: WorkOS.Event.VaultKekCreated.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.VaultKekCreated.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .vaultKekCreated
        }

        private init(
            object: WorkOS.Event.VaultKekCreated.Object,
            id: String,
            event: WorkOS.Event.VaultKekCreated.Event,
            data: WorkOS.Event.VaultKekCreated.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultKekDeleted: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.VaultKekDeleted.Object
        public var id: String
        public let event: WorkOS.Event.VaultKekDeleted.Event
        public var data: WorkOS.Event.VaultKekDeleted.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.VaultKekDeleted.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .vaultKekDeleted
        }

        private init(
            object: WorkOS.Event.VaultKekDeleted.Object,
            id: String,
            event: WorkOS.Event.VaultKekDeleted.Event,
            data: WorkOS.Event.VaultKekDeleted.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultMetadataRead: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.VaultMetadataRead.Object
        public var id: String
        public let event: WorkOS.Event.VaultMetadataRead.Event
        public var data: WorkOS.Event.VaultMetadataRead.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.VaultMetadataRead.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .vaultMetadataRead
        }

        private init(
            object: WorkOS.Event.VaultMetadataRead.Object,
            id: String,
            event: WorkOS.Event.VaultMetadataRead.Event,
            data: WorkOS.Event.VaultMetadataRead.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct VaultNamesListed: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.VaultNamesListed.Object
        public var id: String
        public let event: WorkOS.Event.VaultNamesListed.Event
        public var data: WorkOS.Event.VaultNamesListed.Data
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.Event.VaultNamesListed.Data, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .vaultNamesListed
        }

        private init(
            object: WorkOS.Event.VaultNamesListed.Object,
            id: String,
            event: WorkOS.Event.VaultNamesListed.Event,
            data: WorkOS.Event.VaultNamesListed.Data,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaitlistUserApproved: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.WaitlistUserApproved.Object
        public var id: String
        public let event: WorkOS.Event.WaitlistUserApproved.Event
        public var data: WorkOS.WaitlistUser
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.WaitlistUser, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .waitlistUserApproved
        }

        private init(
            object: WorkOS.Event.WaitlistUserApproved.Object,
            id: String,
            event: WorkOS.Event.WaitlistUserApproved.Event,
            data: WorkOS.WaitlistUser,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaitlistUserCreated: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.WaitlistUserCreated.Object
        public var id: String
        public let event: WorkOS.Event.WaitlistUserCreated.Event
        public var data: WorkOS.WaitlistUser
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.WaitlistUser, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .waitlistUserCreated
        }

        private init(
            object: WorkOS.Event.WaitlistUserCreated.Object,
            id: String,
            event: WorkOS.Event.WaitlistUserCreated.Event,
            data: WorkOS.WaitlistUser,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}

extension WorkOS.Event {
    @Coded(keys: .snake, nulls: .omitted)
    public struct WaitlistUserDenied: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Event.WaitlistUserDenied.Object
        public var id: String
        public let event: WorkOS.Event.WaitlistUserDenied.Event
        public var data: WorkOS.WaitlistUser
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var context: WorkOS.EventContext?

        public init(id: String, data: WorkOS.WaitlistUser, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, context: WorkOS.EventContext? = nil) {
            self.id = id
            self.data = data
            self.createdAt = createdAt
            self.context = context
            self.object = .event
            self.event = .waitlistUserDenied
        }

        private init(
            object: WorkOS.Event.WaitlistUserDenied.Object,
            id: String,
            event: WorkOS.Event.WaitlistUserDenied.Event,
            data: WorkOS.WaitlistUser,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            context: WorkOS.EventContext?
        ) {
            self.object = object
            self.id = id
            self.event = event
            self.data = data
            self.createdAt = createdAt
            self.context = context
        }
    }
}
