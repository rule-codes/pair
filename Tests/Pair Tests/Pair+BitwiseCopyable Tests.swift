import Pair
import Pair_Test_Support
import Testing

private func requiresBitwiseCopyable<T: BitwiseCopyable>(_: T.Type) {}

enum `Pair+BitwiseCopyable Tests` {}

extension `Pair+BitwiseCopyable Tests` {
    @Suite
    struct `Bitwise pairs preserve tuple layout and component conformance` {
    }
}

extension `Pair+BitwiseCopyable Tests`.`Bitwise pairs preserve tuple layout and component conformance` {
    @Suite struct `Bitwise pair layout and conformance follow their components` {}

    @Suite struct `No bitwise pair boundary cases are defined` {}

    @Suite struct `No bitwise pair integration cases are defined` {}

    @Suite(.serialized) struct `No bitwise pair performance cases are defined` {}
}

extension `Pair+BitwiseCopyable Tests`.`Bitwise pairs preserve tuple layout and component conformance`.`Bitwise pair layout and conformance follow their components` {
    @Suite struct `Bitwise pairs match the size stride and alignment of tuples` {}
    @Suite struct `Nested pairs and inline arrays preserve bitwise component capabilities` {}
}

extension `Pair+BitwiseCopyable Tests`.`Bitwise pairs preserve tuple layout and component conformance`.`Bitwise pair layout and conformance follow their components`
    .`Bitwise pairs match the size stride and alignment of tuples`
{

    @Test
    func `Pair of two Ints has same size as tuple of two Ints`() {
        #expect(MemoryLayout<Pair<Int, Int>>.size == MemoryLayout<(Int, Int)>.size)
    }

    @Test
    func `Pair of two Ints has same stride as tuple of two Ints`() {
        #expect(MemoryLayout<Pair<Int, Int>>.stride == MemoryLayout<(Int, Int)>.stride)
    }

    @Test
    func `Pair of two Ints has same alignment as tuple of two Ints`() {
        #expect(MemoryLayout<Pair<Int, Int>>.alignment == MemoryLayout<(Int, Int)>.alignment)
    }

    @Test
    func `A pair has the layout of the tuple of its components`() {
        #expect(Pair<Int, Int>.Laws.layout())
        #expect(Pair<Int8, Int64>.Laws.layout())
        #expect(Pair<UInt8, UInt16>.Laws.layout())
        #expect(Pair<String, Double>.Laws.layout())
        #expect(Pair<Pair<Int8, Int32>, Bool>.Laws.layout())
    }

    @Test
    func `Pair of mixed-width primitives has same size as tuple`() {
        #expect(MemoryLayout<Pair<Int8, Int64>>.size == MemoryLayout<(Int8, Int64)>.size)
        #expect(MemoryLayout<Pair<Int8, Int64>>.stride == MemoryLayout<(Int8, Int64)>.stride)
        #expect(MemoryLayout<Pair<Int8, Int64>>.alignment == MemoryLayout<(Int8, Int64)>.alignment)
    }
}

extension `Pair+BitwiseCopyable Tests`.`Bitwise pairs preserve tuple layout and component conformance`.`Bitwise pair layout and conformance follow their components`
    .`Nested pairs and inline arrays preserve bitwise component capabilities`
{

    @Test
    func `Pair of BitwiseCopyable arms conforms to BitwiseCopyable`() {
        requiresBitwiseCopyable(Pair<Int, Int>.self)
        requiresBitwiseCopyable(Pair<Int8, Int64>.self)
        requiresBitwiseCopyable(Pair<UInt32, Double>.self)
    }

    @Test
    func `Nested Pair of BitwiseCopyable arms conforms to BitwiseCopyable`() {
        requiresBitwiseCopyable(Pair<Pair<Int, Int>, Int>.self)
        requiresBitwiseCopyable(Pair<Int, Pair<Int, Int>>.self)
        requiresBitwiseCopyable(Pair<Pair<Int, Int>, Pair<Int, Int>>.self)
    }

    @Test
    func `InlineArray of Pair preserves element layout`() {

        let array: InlineArray<3, Pair<Int, Int>> = [
            Pair(1, 2),
            Pair(3, 4),
            Pair(5, 6),
        ]
        #expect(array[0].first == 1)
        #expect(array[0].second == 2)
        #expect(array[1].first == 3)
        #expect(array[2].second == 6)
    }
}
