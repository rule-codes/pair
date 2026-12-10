public import Pair

extension Pair where First: ~Copyable & ~Escapable, Second: ~Copyable & ~Escapable {

    @frozen
    public enum Laws {}
}

extension Pair.Laws {

    @inlinable
    public static func layout() -> Bool {
        MemoryLayout<Pair<First, Second>>.size == MemoryLayout<(First, Second)>.size
            && MemoryLayout<Pair<First, Second>>.stride == MemoryLayout<(First, Second)>.stride
            && MemoryLayout<Pair<First, Second>>.alignment == MemoryLayout<(First, Second)>.alignment
    }
}

extension Pair.Laws where First: Comparable & ~Copyable, Second: Comparable & ~Copyable {

    @inlinable
    public static func order(_ lhs: borrowing Pair<First, Second>, _ rhs: borrowing Pair<First, Second>) -> Bool {
        let lexicographic =
            lhs.first < rhs.first
            || (!(rhs.first < lhs.first) && lhs.second < rhs.second)
        return (lhs < rhs) == lexicographic
    }
}

extension Pair.Laws where First: Equatable & ~Copyable, Second: Equatable & ~Copyable {

    @inlinable
    public static func equality(
        _ lhs: borrowing Pair<First, Second>,
        _ rhs: borrowing Pair<First, Second>
    ) -> Bool {
        (lhs == rhs) == (lhs.first == rhs.first && lhs.second == rhs.second)
    }

    @inlinable
    public static func involution(_ make: () -> Pair<First, Second>) -> Bool {
        make().swapped().swapped() == make()
    }

    @inlinable
    public static func identity(first make: () -> Pair<First, Second>) -> Bool {
        make().map(first: { $0 }) == make()
    }

    @inlinable
    public static func identity(second make: () -> Pair<First, Second>) -> Bool {
        make().map(second: { $0 }) == make()
    }
}

extension Pair.Laws where First: ~Copyable, Second: ~Copyable {

    @usableFromInline
    struct Stop: Swift.Error {

        @usableFromInline
        init() {}
    }

    @inlinable
    public static func sequence(_ make: () -> Pair<First, Second>) -> Bool {
        var calls: [String] = []
        _ = make().map(
            first: { value in
                calls.append("first")
                return value
            },
            second: { value in
                calls.append("second")
                return value
            }
        )
        let ordered = calls == ["first", "second"]
        calls = []
        do throws(Stop) {
            _ = try make().map(
                first: { (_: consuming First) throws(Stop) -> First in throw Stop() },
                second: { value throws(Stop) in
                    calls.append("second")
                    return value
                }
            )
            return false
        } catch {
            return ordered && calls.isEmpty
        }
    }
}

extension Pair.Laws where First: Swift.Error & Equatable, Second: Swift.Error & Equatable {

    @inlinable
    public static func failure(_ first: First, _ second: Second) -> Bool {
        let thrown: any Swift.Error = Pair(first, second)
        guard let caught = thrown as? Pair<First, Second> else { return false }
        return caught.first == first && caught.second == second
    }
}
