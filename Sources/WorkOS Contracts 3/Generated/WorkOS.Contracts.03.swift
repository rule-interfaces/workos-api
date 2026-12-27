public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts3.UserManagement.Authorize {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Device: Device.Interface, Sendable {
        public protocol Interface {
            func create(_ request: WorkOSContracts3.UserManagement.Authorize.Device.Request.Create) async throws(WorkOS.Failure) -> WorkOS.DeviceAuthorizationResponse
        }
    }
}

extension WorkOSContracts3.UserManagement.Authorize.Device: HTTP.Interface {}

extension WorkOSContracts3.UserManagement.Authorize.Device.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user_management/authorize/device"
        HTTP.Body.json(WorkOSContracts3.UserManagement.Authorize.Device.Request.Create.self)
    }
}

extension WorkOSContracts3.UserManagement.Authorize.Device {
    public enum Request {}
}

extension WorkOSContracts3.UserManagement.Authorize.Device.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var clientId: String

        public init(clientId: String) {
            self.clientId = clientId
        }
    }
}
