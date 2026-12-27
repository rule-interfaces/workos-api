import Coder_Macros
public import JSON
public import JSON_Macros
public import WorkOS_Types_1

extension WorkOS.Failure {
    @Coded(keys: .snake, nulls: .omitted)
    @frozen public struct Explanation: JSON.Coded, Hashable, Sendable {
        public var code: String?
        public var message: String?
        public var error: String?
        public var errorDescription: String?

        public init(code: String? = nil, message: String? = nil, error: String? = nil, errorDescription: String? = nil) {
            self.code = code
            self.message = message
            self.error = error
            self.errorDescription = errorDescription
        }
    }
}

extension WorkOS.Failure.Explanation {
    public var name: String? { code ?? error }

    public var reason: String? { message ?? errorDescription }
}
