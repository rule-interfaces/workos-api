public import HTTP
public import HTTP_Router_Interface
public import Interface

extension WorkOSContracts1 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Authkit: Authkit.Interface, Sendable {
        public protocol Interface {
            var oauth2: WorkOSContracts1.Authkit.Oauth2 { get }
        }
    }
}

extension WorkOSContracts1.Authkit: HTTP.Interface {}
