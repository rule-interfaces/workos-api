public import HTTP
public import HTTP_Router_Interface
public import Interface

extension WorkOSContracts3.Vault {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct V1: V1.Interface, Sendable {
        public protocol Interface {
            var keys: WorkOSContracts3.Vault.V1.Keys { get }
            var kv: WorkOSContracts3.Vault.V1.Kv { get }
        }
    }
}

extension WorkOSContracts3.Vault.V1: HTTP.Interface {}
