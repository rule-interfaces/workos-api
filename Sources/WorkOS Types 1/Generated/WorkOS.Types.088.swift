public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrganizationAuthorizedConnectApplicationList: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.OrganizationAuthorizedConnectApplicationList.Object
        public var data: [WorkOS.OrganizationAuthorizedConnectApplicationList.Data]
        public var listMetadata: WorkOS.OrganizationAuthorizedConnectApplicationList.ListMetadata

        public init(data: [WorkOS.OrganizationAuthorizedConnectApplicationList.Data], listMetadata: WorkOS.OrganizationAuthorizedConnectApplicationList.ListMetadata) {
            self.data = data
            self.listMetadata = listMetadata
            self.object = .list
        }

        private init(
            object: WorkOS.OrganizationAuthorizedConnectApplicationList.Object,
            data: [WorkOS.OrganizationAuthorizedConnectApplicationList.Data],
            listMetadata: WorkOS.OrganizationAuthorizedConnectApplicationList.ListMetadata
        ) {
            self.object = object
            self.data = data
            self.listMetadata = listMetadata
        }
    }
}

extension WorkOS.OrganizationAuthorizedConnectApplicationList.Object {
    public var description: String { rawValue }
}

extension WorkOS.OrganizationAuthorizedConnectApplicationList.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.OrganizationAuthorizedConnectApplicationList.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authorizedConnectApplication = "authorized_connect_application"
    }
}

extension WorkOS.OrganizationAuthorizedConnectApplicationList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension WorkOS.OrganizationAuthorizedConnectApplicationList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.OrganizationAuthorizedConnectApplicationList.Data.Object
        public var id: String
        public var grantedScopes: [String]
        public var organizationId: String
        public var application: WorkOS.ConnectApplication
        public var userId: String
        public var oauthResource: String?

        public init(id: String, grantedScopes: [String], organizationId: String, application: WorkOS.ConnectApplication, userId: String, oauthResource: String? = nil) {
            self.id = id
            self.grantedScopes = grantedScopes
            self.organizationId = organizationId
            self.application = application
            self.userId = userId
            self.oauthResource = oauthResource
            self.object = .authorizedConnectApplication
        }

        private init(
            object: WorkOS.OrganizationAuthorizedConnectApplicationList.Data.Object,
            id: String,
            grantedScopes: [String],
            organizationId: String,
            application: WorkOS.ConnectApplication,
            userId: String,
            oauthResource: String?
        ) {
            self.object = object
            self.id = id
            self.grantedScopes = grantedScopes
            self.organizationId = organizationId
            self.application = application
            self.userId = userId
            self.oauthResource = oauthResource
        }
    }
}

extension WorkOS.OrganizationAuthorizedConnectApplicationList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ListMetadata: Hashable, Sendable, JSON.Coded {
        public var before: String?
        public var after: String?

        public init(before: String? = nil, after: String? = nil) {
            self.before = before
            self.after = after
        }
    }
}
