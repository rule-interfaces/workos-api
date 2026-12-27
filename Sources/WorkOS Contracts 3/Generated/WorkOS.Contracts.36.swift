public import Form
public import Form_Macros
public import HTTP
import HTTP_Router
import HTTP_Router_Form
public import HTTP_Router_Interface
public import HTTP_Router_JSON
import IETF_RFC_9110
public import Interface
import JSON
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts3.UserManagement.Users {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DataProviders: DataProviders.Interface, Sendable {
        public protocol Interface {
            func list(id: String, _ query: WorkOSContracts3.UserManagement.Users.DataProviders.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOS.DataIntegrationsListResponse
        }
    }
}

extension WorkOSContracts3.UserManagement.Users.DataProviders: HTTP.Interface {}

extension WorkOSContracts3.UserManagement.Users.DataProviders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("user_management/users/external_id/{}")
        "user_management/users"
        \.id
        "data_providers"
        HTTP.Query.form(WorkOSContracts3.UserManagement.Users.DataProviders.Request.ListQuery.self)
    }
}

extension WorkOSContracts3.UserManagement.Users.DataProviders {
    public enum Request {}
}

extension WorkOSContracts3.UserManagement.Users.DataProviders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var organizationId: String?
        public var supportsMultipleConnections: Bool?

        public init(organizationId: String? = nil, supportsMultipleConnections: Bool? = nil) {
            self.organizationId = organizationId
            self.supportsMultipleConnections = supportsMultipleConnections
        }
    }
}
