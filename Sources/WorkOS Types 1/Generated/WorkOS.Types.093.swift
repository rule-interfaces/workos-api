public import Coder
public import Email
import Email_JSON
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ItContact: Hashable, Sendable, JSON.Coded {
        public let object: WorkOS.ItContact.Object
        public var id: String
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>

        public init(id: String, email: Coder::Coder.Text<Email::Email.Address>, createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>) {
            self.id = id
            self.email = email
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.object = .itContact
        }

        private init(
            object: WorkOS.ItContact.Object,
            id: String,
            email: Coder::Coder.Text<Email::Email.Address>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        ) {
            self.object = object
            self.id = id
            self.email = email
            self.createdAt = createdAt
            self.updatedAt = updatedAt
        }
    }
}

extension WorkOS.ItContact.Object {
    public var description: String { rawValue }
}

extension WorkOS.ItContact {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case itContact = "it_contact"
    }
}
