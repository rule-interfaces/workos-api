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

extension WorkOSContracts2.Organizations {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct DataProviders: DataProviders.Interface, Sendable {
        public protocol Interface {
            func list(id: String, _ query: WorkOSContracts2.Organizations.DataProviders.Request.ListQuery) async throws(WorkOS.Failure) -> WorkOS.DataIntegrationsListResponse
        }
    }
}

extension WorkOSContracts2.Organizations.DataProviders: HTTP.Interface {}

extension WorkOSContracts2.Organizations.DataProviders.List: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        HTTP.Segments.Except("organizations/external_id/{}")
        "organizations"
        \.id
        "data_providers"
        HTTP.Query.form(WorkOSContracts2.Organizations.DataProviders.Request.ListQuery.self)
    }
}

extension WorkOSContracts2.Organizations.DataProviders {
    public enum Request {}
}

extension WorkOSContracts2.Organizations.DataProviders.Request {
    @Form(keys: .snake, arrays: .repeated)
    public struct ListQuery: Hashable, Sendable, Form.Coded {
        public var supportsMultipleConnections: Bool?

        public init(supportsMultipleConnections: Bool? = nil) {
            self.supportsMultipleConnections = supportsMultipleConnections
        }
    }
}
