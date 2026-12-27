public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Directory: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Directory.Object
        public var id: String
        public var organizationId: String
        public var externalKey: String
        public var type: WorkOS.Directory.TypeValue
        public var state: WorkOS.Directory.State
        public var name: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var domain: String?
        public var metadata: WorkOS.Directory.Metadata?

        public init(
            id: String,
            organizationId: String,
            externalKey: String,
            type: WorkOS.Directory.TypeValue,
            state: WorkOS.Directory.State,
            name: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            domain: String? = nil,
            metadata: WorkOS.Directory.Metadata? = nil
        ) {
            self.id = id
            self.organizationId = organizationId
            self.externalKey = externalKey
            self.type = type
            self.state = state
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.domain = domain
            self.metadata = metadata
            self.object = .directory
        }

        private init(
            object: WorkOS.Directory.Object,
            id: String,
            organizationId: String,
            externalKey: String,
            type: WorkOS.Directory.TypeValue,
            state: WorkOS.Directory.State,
            name: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            domain: String?,
            metadata: WorkOS.Directory.Metadata?
        ) {
            self.object = object
            self.id = id
            self.organizationId = organizationId
            self.externalKey = externalKey
            self.type = type
            self.state = state
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.domain = domain
            self.metadata = metadata
        }
    }
}

extension WorkOS.Directory.Object {
    public var description: String { rawValue }
}

extension WorkOS.Directory.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "authentik scim v2.0": .authentikScimV20
            case "azure scim v2.0": .azureScimV20
            case "bamboohr": .bamboohr
            case "breathe hr": .breatheHr
            case "cezanne hr": .cezanneHr
            case "cyberark scim v2.0": .cyberarkScimV20
            case "fourth hr": .fourthHr
            case "generic scim v2.0": .genericScimV20
            case "gsuite directory": .gsuiteDirectory
            case "hibob": .hibob
            case "sailpoint scim v2.0": .sailpointScimV20
            case "jump cloud scim v2.0": .jumpCloudScimV20
            case "okta scim v2.0": .oktaScimV20
            case "onelogin scim v2.0": .oneloginScimV20
            case "people hr": .peopleHr
            case "personio": .personio
            case "pingfederate scim v2.0": .pingfederateScimV20
            case "rippling scim v2.0": .ripplingScimV20
            case "s3": .s3
            case "sftp": .sftp
            case "sftp workday": .sftpWorkday
            case "workday": .workday
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .authentikScimV20: "authentik scim v2.0"
        case .azureScimV20: "azure scim v2.0"
        case .bamboohr: "bamboohr"
        case .breatheHr: "breathe hr"
        case .cezanneHr: "cezanne hr"
        case .cyberarkScimV20: "cyberark scim v2.0"
        case .fourthHr: "fourth hr"
        case .genericScimV20: "generic scim v2.0"
        case .gsuiteDirectory: "gsuite directory"
        case .hibob: "hibob"
        case .sailpointScimV20: "sailpoint scim v2.0"
        case .jumpCloudScimV20: "jump cloud scim v2.0"
        case .oktaScimV20: "okta scim v2.0"
        case .oneloginScimV20: "onelogin scim v2.0"
        case .peopleHr: "people hr"
        case .personio: "personio"
        case .pingfederateScimV20: "pingfederate scim v2.0"
        case .ripplingScimV20: "rippling scim v2.0"
        case .s3: "s3"
        case .sftp: "sftp"
        case .sftpWorkday: "sftp workday"
        case .workday: "workday"
        case .other(let value): value
        }
    }
}

extension WorkOS.Directory.State {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "linked": .linked
            case "validating": .validating
            case "invalid_credentials": .invalidCredentials
            case "unlinked": .unlinked
            case "deleting": .deleting
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .linked: "linked"
        case .validating: "validating"
        case .invalidCredentials: "invalid_credentials"
        case .unlinked: "unlinked"
        case .deleting: "deleting"
        case .other(let value): value
        }
    }
}

extension WorkOS.Directory.Metadata {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Users: Hashable, Sendable, JSON.Coded {
        public var active: Int64
        public var inactive: Int64

        public init(active: Int64, inactive: Int64) {
            self.active = active
            self.inactive = inactive
        }
    }
}

extension WorkOS.Directory {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case directory
    }
}

extension WorkOS.Directory {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case authentikScimV20
        case azureScimV20
        case bamboohr
        case breatheHr
        case cezanneHr
        case cyberarkScimV20
        case fourthHr
        case genericScimV20
        case gsuiteDirectory
        case hibob
        case sailpointScimV20
        case jumpCloudScimV20
        case oktaScimV20
        case oneloginScimV20
        case peopleHr
        case personio
        case pingfederateScimV20
        case ripplingScimV20
        case s3
        case sftp
        case sftpWorkday
        case workday
        case other(String)
    }
}

extension WorkOS.Directory {
    public enum State: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case linked
        case validating
        case invalidCredentials
        case unlinked
        case deleting
        case other(String)
    }
}

extension WorkOS.Directory {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Metadata: Hashable, Sendable, JSON.Coded {
        public var users: WorkOS.Directory.Metadata.Users
        public var groups: Int64

        public init(users: WorkOS.Directory.Metadata.Users, groups: Int64) {
            self.users = users
            self.groups = groups
        }
    }
}
