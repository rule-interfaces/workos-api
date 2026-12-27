public import JSON
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DirectorySyncResponse: Hashable, Sendable, JSON.Coded {
        public let status: WorkOS.DirectorySyncResponse.Status

        public init() {
            self.status = .queued
        }

        private init(status: WorkOS.DirectorySyncResponse.Status) {
            self.status = status
        }
    }
}

extension WorkOS.DirectorySyncResponse.Status {
    public var description: String { rawValue }
}

extension WorkOS.DirectorySyncResponse {
    public enum Status: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case queued
    }
}
