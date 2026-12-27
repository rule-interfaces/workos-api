public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UserOrganizationMembershipBaseList: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.UserOrganizationMembershipBaseList.Object
        public var data: [WorkOS.UserOrganizationMembershipBaseList.Data]
        public var listMetadata: WorkOS.UserOrganizationMembershipBaseList.ListMetadata

        public init(data: [WorkOS.UserOrganizationMembershipBaseList.Data], listMetadata: WorkOS.UserOrganizationMembershipBaseList.ListMetadata) {
            self.data = data
            self.listMetadata = listMetadata
            self.object = .list
        }

        private init(
            object: WorkOS.UserOrganizationMembershipBaseList.Object,
            data: [WorkOS.UserOrganizationMembershipBaseList.Data],
            listMetadata: WorkOS.UserOrganizationMembershipBaseList.ListMetadata
        ) {
            self.object = object
            self.data = data
            self.listMetadata = listMetadata
        }
    }
}

extension WorkOS.UserOrganizationMembershipBaseList.Object {
    public var description: String { rawValue }
}

extension WorkOS.UserOrganizationMembershipBaseList.Data.Object {
    public var description: String { rawValue }
}

extension WorkOS.UserOrganizationMembershipBaseList.Data.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "active": .active
            case "inactive": .inactive
            case "pending": .pending
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .active: "active"
        case .inactive: "inactive"
        case .pending: "pending"
        case .other(let value): value
        }
    }
}

extension WorkOS.UserOrganizationMembershipBaseList.Data {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case organizationMembership = "organization_membership"
    }
}

extension WorkOS.UserOrganizationMembershipBaseList.Data {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case active
        case inactive
        case pending
        case other(String)
    }
}

extension WorkOS.UserOrganizationMembershipBaseList {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case list
    }
}

extension WorkOS.UserOrganizationMembershipBaseList {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Data: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.UserOrganizationMembershipBaseList.Data.Object
        public var id: String
        public var userId: String
        public var organizationId: String
        public var status: WorkOS.UserOrganizationMembershipBaseList.Data.Status
        public var directoryManaged: Bool
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var organizationName: String?
        public var customAttributes: JSON?

        public init(
            id: String,
            userId: String,
            organizationId: String,
            status: WorkOS.UserOrganizationMembershipBaseList.Data.Status,
            directoryManaged: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            organizationName: String? = nil,
            customAttributes: JSON? = nil
        ) {
            self.id = id
            self.userId = userId
            self.organizationId = organizationId
            self.status = status
            self.directoryManaged = directoryManaged
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.organizationName = organizationName
            self.customAttributes = customAttributes
            self.object = .organizationMembership
        }

        private init(
            object: WorkOS.UserOrganizationMembershipBaseList.Data.Object,
            id: String,
            userId: String,
            organizationId: String,
            status: WorkOS.UserOrganizationMembershipBaseList.Data.Status,
            directoryManaged: Bool,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            organizationName: String?,
            customAttributes: JSON?
        ) {
            self.object = object
            self.id = id
            self.userId = userId
            self.organizationId = organizationId
            self.status = status
            self.directoryManaged = directoryManaged
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.organizationName = organizationName
            self.customAttributes = customAttributes
        }
    }
}

extension WorkOS.UserOrganizationMembershipBaseList {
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
