#if HTTPClient
    public import HTTP
    public import HTTP_Client
    public import IETF_RFC_3986
    import IETF_RFC_6750
    public import IETF_RFC_9110
    public import WorkOS

    extension WorkOS {
        public static func origin(of environment: WorkOS.Environment) -> IETF.RFC.`3986`.URI {
            switch environment {
            case .production: IETF.RFC.`3986`.URI(unchecked: "https://api.workos.com")
            case .staging: IETF.RFC.`3986`.URI(unchecked: "https://api.workos-test.com")
            }
        }

        public static func client(
            key: WorkOS.Key,
            at origin: IETF.RFC.`3986`.URI = WorkOS.origin(of: .production),
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            try Self.authorized(by: key.description, at: origin, over: client)
        }

        public static func client(
            token: WorkOS.Token,
            at origin: IETF.RFC.`3986`.URI = WorkOS.origin(of: .production),
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            try Self.authorized(by: token.description, at: origin, over: client)
        }

        private static func authorized(
            by credential: String,
            at origin: IETF.RFC.`3986`.URI,
            over client: HTTP.Client
        ) throws(IETF.RFC.`9110`.Field.Error) -> HTTP.Client {
            let bearer: IETF.RFC.`6750`.Bearer
            do throws(IETF.RFC.`6750`.Bearer.Error) {
                bearer = try IETF.RFC.`6750`.Bearer(token: credential)
            } catch {
                throw .invalidFieldValue(value: "", reason: error.description)
            }
            return try client.origin(origin).bearer(bearer)
        }
    }
#endif
