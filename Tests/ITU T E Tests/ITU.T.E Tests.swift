import ITU_T_E
import Testing

@Suite
struct `ITU.T.E Tests` {
    @Test
    func `the family's namespace is named by its series letter`() {
        #expect("\(ITU.T.E.self)" == "E")
    }
}
