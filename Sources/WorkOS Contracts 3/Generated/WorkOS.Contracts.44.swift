public import HTTP
public import HTTP_Router_Interface
public import Interface

extension WorkOSContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct UserManagement: UserManagement.Interface, Sendable {
        public protocol Interface {
            var authenticate: WorkOSContracts3.UserManagement.Authenticate { get }
            var authkitOauthResources: WorkOSContracts3.UserManagement.AuthkitOauthResources { get }
            var authorize: WorkOSContracts3.UserManagement.Authorize { get }
            var corsOrigins: WorkOSContracts3.UserManagement.CorsOrigins { get }
            var emailVerification: WorkOSContracts3.UserManagement.EmailVerification { get }
            var invitations: WorkOSContracts3.UserManagement.Invitations { get }
            var jwtTemplate: WorkOSContracts3.UserManagement.JwtTemplate { get }
            var logoutUris: WorkOSContracts3.UserManagement.LogoutUris { get }
            var magicAuth: WorkOSContracts3.UserManagement.MagicAuth { get }
            var organizationMemberships: WorkOSContracts3.UserManagement.OrganizationMemberships { get }
            var passwordReset: WorkOSContracts3.UserManagement.PasswordReset { get }
            var radarChallenges: WorkOSContracts3.UserManagement.RadarChallenges { get }
            var redirectUris: WorkOSContracts3.UserManagement.RedirectUris { get }
            var sessions: WorkOSContracts3.UserManagement.Sessions { get }
            var users: WorkOSContracts3.UserManagement.Users { get }
            var waitlistEntries: WorkOSContracts3.UserManagement.WaitlistEntries { get }
            var waitlists: WorkOSContracts3.UserManagement.Waitlists { get }
        }
    }
}

extension WorkOSContracts3.UserManagement: HTTP.Interface {}
