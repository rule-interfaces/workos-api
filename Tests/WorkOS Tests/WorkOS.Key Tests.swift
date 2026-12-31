import Testing
import WorkOS

@Suite struct `WorkOS.Key Tests` {}

extension `WorkOS.Key Tests` {
    @Test
    func `a key made from a string keeps its text`() {
        let text: Swift.String = "sk_test"
        let key = WorkOS.Key(text)

        #expect(key == WorkOS.Key(rawValue: text))
        #expect(key.description == text)
    }
}
