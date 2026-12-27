import WorkOS_Contracts_3
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOS.Path.UserManagement.Authorize {
    public struct Device: Sendable {
        package let contract: WorkOSContracts.API
    }
}

extension WorkOS.Path.UserManagement.Authorize {
    public var device: WorkOS.Path.UserManagement.Authorize.Device { .init(contract: contract) }
}

extension WorkOS.Path.UserManagement.Authorize.Device {
    public func create(clientId: String) async throws(WorkOS.Failure) -> WorkOS.DeviceAuthorizationResponse {
        try await self.contract.userManagement.authorize.device.create(WorkOSContracts3.UserManagement.Authorize.Device.Request.Create(clientId: clientId))
    }
}
