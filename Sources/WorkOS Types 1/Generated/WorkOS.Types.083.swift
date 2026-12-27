public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DataIntegrationConfigurationListResponse: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.DataIntegrationConfigurationListResponse.Object
        public var data: [WorkOS.DataIntegrationConfigurationResponse]

        public init(data: [WorkOS.DataIntegrationConfigurationResponse]) {
            self.data = data
            self.object = .list
        }

        private init(object: WorkOS.DataIntegrationConfigurationListResponse.Object, data: [WorkOS.DataIntegrationConfigurationResponse]) {
            self.object = object
            self.data = data
        }
    }
}

extension WorkOS.DataIntegrationConfigurationListResponse.Object {
    public var description: String { rawValue }
}

extension WorkOS.DataIntegrationConfigurationListResponse {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}
