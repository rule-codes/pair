# pair

Use this package when you need exactly two values held together as one value, including values that are noncopyable or nonescapable, which a Swift tuple cannot carry with conformances.

Class: atom.

Licence: AGPL 3.0 only, or the [commercial licence](https://rule.codes/licence), from €1,000 a year.

## Install

- `.package(url: "https://github.com/rule-codes/pair", branch: "main")`
- `.product(name: "Pair", package: "pair")`
- `.product(name: "Pair Test Support", package: "pair")`

## Products

- `Pair` (library)
- `Pair Test Support` (library)

## Platforms

- macOS 27
- iOS 27
- tvOS 27
- watchOS 27
- visionOS 27

## Interface

### Pair

- `Pair` (struct)

### Pair_Test_Support

- `Pair.Laws` (enum)

## Laws

- `Pair.Laws.equality(_:_:)`
- `Pair.Laws.failure(_:_:)`
- `Pair.Laws.identity(first:)`
- `Pair.Laws.identity(second:)`
- `Pair.Laws.involution(_:)`
- `Pair.Laws.layout()`
- `Pair.Laws.order(_:_:)`
- `Pair.Laws.sequence(_:)`
