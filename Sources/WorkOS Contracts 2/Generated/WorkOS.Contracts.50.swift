public import HTTP
public import HTTP_Router_Interface
public import Interface

extension WorkOSContracts2 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Sso: Sso.Interface, Sendable {
        public protocol Interface {
            var authorize: WorkOSContracts2.Sso.Authorize { get }
            var jwks: WorkOSContracts2.Sso.Jwks { get }
            var logout: WorkOSContracts2.Sso.Logout { get }
            var profile: WorkOSContracts2.Sso.Profile { get }
            var token: WorkOSContracts2.Sso.Token { get }
        }
    }
}

extension WorkOSContracts2.Sso: HTTP.Interface {}
