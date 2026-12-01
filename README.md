# pair

Use this package when you need exactly two values held together as one value, including values that are noncopyable or nonescapable, which a Swift tuple cannot carry with conformances. Start from `Pair<First, Second>`. For a product of any number of copyable values, use swift-product instead. For exactly one of two values, use swift-either.

## Laws

- `Pair<First, Second>` has the same size, stride and alignment as the tuple `(First, Second)`, so a pair can stand in for a tuple in memory.
- Ordering is lexicographic: `first` decides, and `second` is compared only when the `first` components are equal.
- Two pairs are equal exactly when both components are equal.
- `swapped` is an involution: swapping twice returns the original pair.
- Mapping one component with the identity function returns the pair unchanged.
- Mapping both components runs the `first` transform before the `second` transform. If the `first` transform throws, the `second` transform is never called.
- Thrown as an error, a `Pair<First, Second>` means both failures hold at the same time.
