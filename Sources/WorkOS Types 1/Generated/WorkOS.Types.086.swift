public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Group: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.Group.Object
        public var id: String
        public var organizationId: String
        public var name: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var description: String?

        public init(
            id: String,
            organizationId: String,
            name: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String? = nil
        ) {
            self.id = id
            self.organizationId = organizationId
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
            self.object = .group
        }

        private init(
            object: WorkOS.Group.Object,
            id: String,
            organizationId: String,
            name: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            description: String?
        ) {
            self.object = object
            self.id = id
            self.organizationId = organizationId
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.description = description
        }
    }
}

extension WorkOS.Group.Object {
    public var description: String { rawValue }
}

extension WorkOS.Group {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case group
    }
}
