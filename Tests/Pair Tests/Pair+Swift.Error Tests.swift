import Pair
import Pair_Test_Support
import Testing

enum `Pair+Swift.Error Tests` {}

extension `Pair+Swift.Error Tests` {
    @Suite struct `Pair of errors` {
        struct Late: Swift::Error, Equatable {}
        struct Absent: Swift::Error, Equatable {}

        @Test func `two errors that hold at once are thrown as one pair`() {
            #expect(throws: Pair(Late(), Absent())) { throw Pair(Late(), Absent()) }
        }

        @Test func `a thrown pair is caught with both failures`() {
            #expect(Pair<Late, Absent>.Laws.failure(Late(), Absent()))
        }
    }
}
