public import Coder
public import IETF_RFC_3986
public import JSON
import JSON_IETF_RFC_3986
public import JSON_Macros

extension WorkOS {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DeviceAuthorizationResponse: Hashable, Sendable, JSON.Coded {
        public var deviceCode: String
        public var userCode: String
        public var verificationUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>
        public var expiresIn: Double
        public var verificationUriComplete: Coder::Coder.Text<IETF.RFC.`3986`.URI>?
        public var interval: Double?

        public init(
            deviceCode: String,
            userCode: String,
            verificationUri: Coder::Coder.Text<IETF.RFC.`3986`.URI>,
            expiresIn: Double,
            verificationUriComplete: Coder::Coder.Text<IETF.RFC.`3986`.URI>? = nil,
            interval: Double? = nil
        ) {
            self.deviceCode = deviceCode
            self.userCode = userCode
            self.verificationUri = verificationUri
            self.expiresIn = expiresIn
            self.verificationUriComplete = verificationUriComplete
            self.interval = interval
        }
    }
}
