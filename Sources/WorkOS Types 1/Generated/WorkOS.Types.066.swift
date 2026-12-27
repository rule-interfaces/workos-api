public import Coder
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectoryGroup: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.DirectoryGroup.Object
        public var id: String
        public var idpId: String
        public var directoryId: String
        public var organizationId: String
        public var name: String
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var rawAttributes: JSON?

        public init(
            id: String,
            idpId: String,
            directoryId: String,
            organizationId: String,
            name: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            rawAttributes: JSON? = nil
        ) {
            self.id = id
            self.idpId = idpId
            self.directoryId = directoryId
            self.organizationId = organizationId
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.rawAttributes = rawAttributes
            self.object = .directoryGroup
        }

        private init(
            object: WorkOS.DirectoryGroup.Object,
            id: String,
            idpId: String,
            directoryId: String,
            organizationId: String,
            name: String,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            rawAttributes: JSON?
        ) {
            self.object = object
            self.id = id
            self.idpId = idpId
            self.directoryId = directoryId
            self.organizationId = organizationId
            self.name = name
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.rawAttributes = rawAttributes
        }
    }
}

extension WorkOS.DirectoryGroup.Object {
    public var description: String { rawValue }
}

extension WorkOS.DirectoryGroup {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case directoryGroup = "directory_group"
    }
}
