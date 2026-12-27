import Coder_Macros
public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JwksResponse: Hashable, Sendable, JSON.Coded {
        public var keys: [WorkOS.JwksResponse.Keys]

        public init(keys: [WorkOS.JwksResponse.Keys]) {
            self.keys = keys
        }
    }
}

extension WorkOS.JwksResponse.Keys.Alg {
    public var description: String { rawValue }
}

extension WorkOS.JwksResponse.Keys.Kty {
    public var description: String { rawValue }
}

extension WorkOS.JwksResponse.Keys.Use {
    public var description: String { rawValue }
}

extension WorkOS.JwksResponse.Keys {
    public enum Alg: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rs256 = "RS256"
    }
}

extension WorkOS.JwksResponse.Keys {
    public enum Kty: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case rsa = "RSA"
    }
}

extension WorkOS.JwksResponse.Keys {
    public enum Use: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sig
    }
}

extension WorkOS.JwksResponse {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Keys: Hashable, Sendable, JSON.Coded {
        public let alg: WorkOS.JwksResponse.Keys.Alg
        public let kty: WorkOS.JwksResponse.Keys.Kty
        public let use: WorkOS.JwksResponse.Keys.Use
        public var x5c: [String]
        public var n: String
        public var e: String
        public var kid: String
        @Named("x5t#S256")
        public var x5tS256: String

        public init(x5c: [String], n: String, e: String, kid: String, x5tS256: String) {
            self.x5c = x5c
            self.n = n
            self.e = e
            self.kid = kid
            self.x5tS256 = x5tS256
            self.alg = .rs256
            self.kty = .rsa
            self.use = .sig
        }

        private init(alg: WorkOS.JwksResponse.Keys.Alg, kty: WorkOS.JwksResponse.Keys.Kty, use: WorkOS.JwksResponse.Keys.Use, x5c: [String], n: String, e: String, kid: String, x5tS256: String) {
            self.alg = alg
            self.kty = kty
            self.use = use
            self.x5c = x5c
            self.n = n
            self.e = e
            self.kid = kid
            self.x5tS256 = x5tS256
        }
    }
}
