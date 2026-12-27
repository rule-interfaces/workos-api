public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AuthorizedConnectApplicationList: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.AuthorizedConnectApplicationList.Object
        public var data: [WorkOS.AuthorizedConnectApplicationList.Data]
        public var listMetadata: WorkOS.AuthorizedConnectApplicationList.ListMetadata

        public init(data: [WorkOS.AuthorizedConnectApplicationList.Data], listMetadata: WorkOS.AuthorizedConnectApplicationList.ListMetadata) {
            self.data = data
            self.listMetadata = listMetadata
            self.object = .list
        }

        private init(object: WorkOS.AuthorizedConnectApplicationList.Object, data: [WorkOS.AuthorizedConnectApplicationList.Data], listMetadata: WorkOS.AuthorizedConnectApplicationList.ListMetadata) {
            self.object = object
            self.data = data
            self.listMetadata = listMetadata
        }
    }
}

extension WorkOS.AuthorizedConnectApplicationList.Object {
    public var description: String { rawValue }
}

extension WorkOS.AuthorizedConnectApplicationList.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.AuthorizedConnectApplicationList.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case authorizedConnectApplication = "authorized_connect_application"
    }
}

extension WorkOS.AuthorizedConnectApplicationList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension WorkOS.AuthorizedConnectApplicationList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.AuthorizedConnectApplicationList.Data.Object
        public var id: String
        public var grantedScopes: [String]
        public var application: WorkOS.ConnectApplication
        public var oauthResource: String?
        public var organizationId: String?

        public init(id: String, grantedScopes: [String], application: WorkOS.ConnectApplication, oauthResource: String? = nil, organizationId: String? = nil) {
            self.id = id
            self.grantedScopes = grantedScopes
            self.application = application
            self.oauthResource = oauthResource
            self.organizationId = organizationId
            self.object = .authorizedConnectApplication
        }

        private init(
            object: WorkOS.AuthorizedConnectApplicationList.Data.Object,
            id: String,
            grantedScopes: [String],
            application: WorkOS.ConnectApplication,
            oauthResource: String?,
            organizationId: String?
        ) {
            self.object = object
            self.id = id
            self.grantedScopes = grantedScopes
            self.application = application
            self.oauthResource = oauthResource
            self.organizationId = organizationId
        }
    }
}

extension WorkOS.AuthorizedConnectApplicationList {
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
