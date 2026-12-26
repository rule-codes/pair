#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Pair
    import Testing

    extension Allocations {
        private static let element: Swift.Int = 1
        private static let pair = Pair<Swift.Int, Swift.Int>(1, 2)

        @Testing::Test
        func `an initializer and a swap make no allocation`() {
            Self.record("Pair.init(_:_:)", expected: 0) {
                Benchmark.consume(Pair<Swift.Int, Swift.Int>(Self.element, Self.element))
            }
            Self.record("Pair.swapped()", expected: 0) {
                Benchmark.consume(Self.pair.swapped())
            }
            Self.record("Pair.swapped(_:)", expected: 0) {
                Benchmark.consume(Pair<Swift.Int, Swift.Int>.swapped(Self.pair))
            }
        }

        @Testing::Test
        func `a map of one element makes no allocation`() {
            Self.record("Pair.map(first:)", expected: 0) {
                Benchmark.consume(Self.pair.map(first: { $0 }))
            }
            Self.record("Pair.map(second:)", expected: 0) {
                Benchmark.consume(Self.pair.map(second: { $0 }))
            }
            Self.record("Pair.map(_:first:)", expected: 0) {
                Benchmark.consume(Pair<Swift.Int, Swift.Int>.map(Self.pair, first: { $0 }))
            }
            Self.record("Pair.map(_:second:)", expected: 0) {
                Benchmark.consume(Pair<Swift.Int, Swift.Int>.map(Self.pair, second: { $0 }))
            }
        }

        @Testing::Test
        func `a map of both elements makes no allocation`() {
            Self.record("Pair.map(first:second:)", expected: 0) {
                Benchmark.consume(Self.pair.map(first: { $0 }, second: { $0 }))
            }
            Self.record("Pair.map(_:first:second:)", expected: 0) {
                Benchmark.consume(Pair<Swift.Int, Swift.Int>.map(Self.pair, first: { $0 }, second: { $0 }))
            }
        }
    }
#endif
