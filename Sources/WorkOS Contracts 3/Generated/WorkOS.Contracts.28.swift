public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
public import JSON
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts3.UserManagement.Users.EmailVerification {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct Confirm: Confirm.Interface, Sendable {
        public protocol Interface {
            func create(id: String, _ request: WorkOSContracts3.UserManagement.Users.EmailVerification.Confirm.Request.Create) async throws(WorkOS.Failure) -> WorkOS.VerifyEmailResponse
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.EmailVerification.Confirm: HTTP.Interface {}

extension WorkOSContracts3.UserManagement.Users.EmailVerification.Confirm.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user_management/users"
        \.id
        "email_verification/confirm"
        HTTP.Body.json(WorkOSContracts3.UserManagement.Users.EmailVerification.Confirm.Request.Create.self)
    }
}

extension WorkOSContracts3.UserManagement.Users.EmailVerification.Confirm {
    public enum Request {}
}

extension WorkOSContracts3.UserManagement.Users.EmailVerification.Confirm.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var code: String

        public init(code: String) {
            self.code = code
        }
    }
}
