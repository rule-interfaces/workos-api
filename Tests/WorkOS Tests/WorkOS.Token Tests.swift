import Testing
import WorkOS

@Suite struct `WorkOS.Token Tests` {}

extension `WorkOS.Token Tests` {
    @Test
    func `a token made from a string keeps its text`() {
        let text: Swift.String = "token_01"
        let token = WorkOS.Token(text)

        #expect(token == WorkOS.Token(rawValue: text))
        #expect(token.description == text)
    }

    @Test
    func `a token written as a literal keeps its text`() {
        let token: WorkOS.Token = "token_01"

        #expect(token == WorkOS.Token(rawValue: "token_01"))
    }
}
