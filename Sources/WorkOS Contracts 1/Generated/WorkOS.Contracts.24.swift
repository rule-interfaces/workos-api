public import HTTP
public import HTTP_Router_Interface
public import Interface

extension WorkOSContracts1.Authkit {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Oauth2: Oauth2.Interface, Sendable {
        public protocol Interface {
            var complete: WorkOSContracts1.Authkit.Oauth2.Complete { get }
        }
    }
}

extension WorkOSContracts1.Authkit.Oauth2: HTTP.Interface {}
