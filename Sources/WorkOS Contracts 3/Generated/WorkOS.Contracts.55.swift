public import HTTP
public import HTTP_Router_Interface
public import Interface

extension WorkOSContracts3 {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Vault: Vault.Interface, Sendable {
        public protocol Interface {
            var v1: WorkOSContracts3.Vault.V1 { get }
        }
    }
}

extension WorkOSContracts3.Vault: HTTP.Interface {}
