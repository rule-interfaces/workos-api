public import Coder
public import Email
import Email_JSON
public import HTTP
public import HTTP_Router_Interface
public import HTTP_Router_JSON
public import IETF_RFC_3339
import IETF_RFC_9110
public import Interface
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros
public import WorkOS_Types
public import WorkOS_Types_1

extension WorkOSContracts3.UserManagement {
    @Interface(.concrete, inputConformances: ["Swift.Hashable", "Swift.Sendable"])
    public struct MagicAuth: MagicAuth.Interface, Sendable {
        public protocol Interface {
            func create(_ request: WorkOSContracts3.UserManagement.MagicAuth.Request.Create) async throws(WorkOS.Failure) -> WorkOSContracts3.UserManagement.MagicAuth.Reply.Create
            func get(id: String) async throws(WorkOS.Failure) -> WorkOS.MagicAuth
        }
    }
}

extension WorkOSContracts3.UserManagement.MagicAuth: HTTP.Interface {}

extension WorkOSContracts3.UserManagement.MagicAuth.Create: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .post
        "user_management/magic_auth"
        HTTP.Body.json(WorkOSContracts3.UserManagement.MagicAuth.Request.Create.self)
    }
}

extension WorkOSContracts3.UserManagement.MagicAuth.Get: HTTP.Operation {
    @HTTP.Route<Input>.Builder
    public static var route: HTTP.Route<Input> {
        .get
        "user_management/magic_auth"
        \.id
    }
}

extension WorkOSContracts3.UserManagement.MagicAuth {
    public enum Request {}
}

extension WorkOSContracts3.UserManagement.MagicAuth.Request {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public var email: Coder::Coder.Text<Email::Email.Address>
        public var invitationToken: String?
        public var ipAddress: String?
        public var userAgent: String?
        public var radarAuthAttemptId: String?
        public var signalsId: String?
        public var locale: WorkOSContracts3.UserManagement.MagicAuth.Request.Create.Locale?

        public init(
            email: Coder::Coder.Text<Email::Email.Address>,
            invitationToken: String? = nil,
            ipAddress: String? = nil,
            userAgent: String? = nil,
            radarAuthAttemptId: String? = nil,
            signalsId: String? = nil,
            locale: WorkOSContracts3.UserManagement.MagicAuth.Request.Create.Locale? = nil
        ) {
            self.email = email
            self.invitationToken = invitationToken
            self.ipAddress = ipAddress
            self.userAgent = userAgent
            self.radarAuthAttemptId = radarAuthAttemptId
            self.signalsId = signalsId
            self.locale = locale
        }
    }
}

extension WorkOSContracts3.UserManagement.MagicAuth {
    public enum Reply {}
}

extension WorkOSContracts3.UserManagement.MagicAuth.Reply {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Create: Hashable, Sendable, JSON.Coded {
        public let object: WorkOSContracts3.UserManagement.MagicAuth.Reply.Create.Object
        public var id: String
        public var userId: String
        public var email: String
        public var expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>
        public var code: String
        public var radarAuthAttemptId: String?

        public init(
            id: String,
            userId: String,
            email: String,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            code: String,
            radarAuthAttemptId: String? = nil
        ) {
            self.id = id
            self.userId = userId
            self.email = email
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.code = code
            self.radarAuthAttemptId = radarAuthAttemptId
            self.object = .magicAuth
        }

        private init(
            object: WorkOSContracts3.UserManagement.MagicAuth.Reply.Create.Object,
            id: String,
            userId: String,
            email: String,
            expiresAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>,
            code: String,
            radarAuthAttemptId: String?
        ) {
            self.object = object
            self.id = id
            self.userId = userId
            self.email = email
            self.expiresAt = expiresAt
            self.createdAt = createdAt
            self.updatedAt = updatedAt
            self.code = code
            self.radarAuthAttemptId = radarAuthAttemptId
        }
    }
}

extension WorkOSContracts3.UserManagement.MagicAuth.Request.Create.Locale {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "af": .af
            case "am": .am
            case "ar": .ar
            case "bg": .bg
            case "bn": .bn
            case "bs": .bs
            case "ca": .ca
            case "cs": .cs
            case "da": .da
            case "de": .de
            case "de-DE": .deDe
            case "el": .el
            case "en": .en
            case "en-AU": .enAu
            case "en-CA": .enCa
            case "en-GB": .enGb
            case "en-US": .enUs
            case "es": .es
            case "es-419": .es419
            case "es-ES": .esEs
            case "es-US": .esUs
            case "et": .et
            case "fa": .fa
            case "fi": .fi
            case "fil": .fil
            case "fr": .fr
            case "fr-BE": .frBe
            case "fr-CA": .frCa
            case "fr-FR": .frFr
            case "fy": .fy
            case "gl": .gl
            case "gu": .gu
            case "ha": .ha
            case "he": .he
            case "hi": .hi
            case "hr": .hr
            case "hu": .hu
            case "hy": .hy
            case "id": .id
            case "is": .`is`
            case "it": .it
            case "it-IT": .itIt
            case "ja": .ja
            case "jv": .jv
            case "ka": .ka
            case "kk": .kk
            case "km": .km
            case "kn": .kn
            case "ko": .ko
            case "lt": .lt
            case "lv": .lv
            case "mk": .mk
            case "ml": .ml
            case "mn": .mn
            case "mr": .mr
            case "ms": .ms
            case "my": .my
            case "nb": .nb
            case "ne": .ne
            case "nl": .nl
            case "nl-BE": .nlBe
            case "nl-NL": .nlNl
            case "nn": .nn
            case "no": .no
            case "pa": .pa
            case "pl": .pl
            case "pt": .pt
            case "pt-BR": .ptBr
            case "pt-PT": .ptPt
            case "ro": .ro
            case "ru": .ru
            case "sk": .sk
            case "sl": .sl
            case "sq": .sq
            case "sr": .sr
            case "sv": .sv
            case "sw": .sw
            case "ta": .ta
            case "te": .te
            case "th": .th
            case "tr": .tr
            case "uk": .uk
            case "ur": .ur
            case "uz": .uz
            case "vi": .vi
            case "zh": .zh
            case "zh-CN": .zhCn
            case "zh-HK": .zhHk
            case "zh-TW": .zhTw
            case "zu": .zu
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .af: "af"
        case .am: "am"
        case .ar: "ar"
        case .bg: "bg"
        case .bn: "bn"
        case .bs: "bs"
        case .ca: "ca"
        case .cs: "cs"
        case .da: "da"
        case .de: "de"
        case .deDe: "de-DE"
        case .el: "el"
        case .en: "en"
        case .enAu: "en-AU"
        case .enCa: "en-CA"
        case .enGb: "en-GB"
        case .enUs: "en-US"
        case .es: "es"
        case .es419: "es-419"
        case .esEs: "es-ES"
        case .esUs: "es-US"
        case .et: "et"
        case .fa: "fa"
        case .fi: "fi"
        case .fil: "fil"
        case .fr: "fr"
        case .frBe: "fr-BE"
        case .frCa: "fr-CA"
        case .frFr: "fr-FR"
        case .fy: "fy"
        case .gl: "gl"
        case .gu: "gu"
        case .ha: "ha"
        case .he: "he"
        case .hi: "hi"
        case .hr: "hr"
        case .hu: "hu"
        case .hy: "hy"
        case .id: "id"
        case .`is`: "is"
        case .it: "it"
        case .itIt: "it-IT"
        case .ja: "ja"
        case .jv: "jv"
        case .ka: "ka"
        case .kk: "kk"
        case .km: "km"
        case .kn: "kn"
        case .ko: "ko"
        case .lt: "lt"
        case .lv: "lv"
        case .mk: "mk"
        case .ml: "ml"
        case .mn: "mn"
        case .mr: "mr"
        case .ms: "ms"
        case .my: "my"
        case .nb: "nb"
        case .ne: "ne"
        case .nl: "nl"
        case .nlBe: "nl-BE"
        case .nlNl: "nl-NL"
        case .nn: "nn"
        case .no: "no"
        case .pa: "pa"
        case .pl: "pl"
        case .pt: "pt"
        case .ptBr: "pt-BR"
        case .ptPt: "pt-PT"
        case .ro: "ro"
        case .ru: "ru"
        case .sk: "sk"
        case .sl: "sl"
        case .sq: "sq"
        case .sr: "sr"
        case .sv: "sv"
        case .sw: "sw"
        case .ta: "ta"
        case .te: "te"
        case .th: "th"
        case .tr: "tr"
        case .uk: "uk"
        case .ur: "ur"
        case .uz: "uz"
        case .vi: "vi"
        case .zh: "zh"
        case .zhCn: "zh-CN"
        case .zhHk: "zh-HK"
        case .zhTw: "zh-TW"
        case .zu: "zu"
        case .other(let value): value
        }
    }
}

extension WorkOSContracts3.UserManagement.MagicAuth.Request.Create {
    public enum Locale: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case af
        case am
        case ar
        case bg
        case bn
        case bs
        case ca
        case cs
        case da
        case de
        case deDe
        case el
        case en
        case enAu
        case enCa
        case enGb
        case enUs
        case es
        case es419
        case esEs
        case esUs
        case et
        case fa
        case fi
        case fil
        case fr
        case frBe
        case frCa
        case frFr
        case fy
        case gl
        case gu
        case ha
        case he
        case hi
        case hr
        case hu
        case hy
        case id
        case `is`
        case it
        case itIt
        case ja
        case jv
        case ka
        case kk
        case km
        case kn
        case ko
        case lt
        case lv
        case mk
        case ml
        case mn
        case mr
        case ms
        case my
        case nb
        case ne
        case nl
        case nlBe
        case nlNl
        case nn
        case no
        case pa
        case pl
        case pt
        case ptBr
        case ptPt
        case ro
        case ru
        case sk
        case sl
        case sq
        case sr
        case sv
        case sw
        case ta
        case te
        case th
        case tr
        case uk
        case ur
        case uz
        case vi
        case zh
        case zhCn
        case zhHk
        case zhTw
        case zu
        case other(String)
    }
}

extension WorkOSContracts3.UserManagement.MagicAuth.Reply.Create.Object {
    public var description: String { rawValue }
}

extension WorkOSContracts3.UserManagement.MagicAuth.Reply.Create {
    public enum Object: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case magicAuth = "magic_auth"
    }
}
