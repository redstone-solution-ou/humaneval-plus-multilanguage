/// Returns only the integers of the given array of arbitrary values, in their original order.
///
/// Only values of type `Int` count as integers: a `Bool` or a `Double` is not an integer,
/// and the integers inside nested collections are not included.
///
///     filterIntegers(["a", 3.14, 5])
///     // [5]
///     filterIntegers([1, 2, 3, "abc", [String: Any](), [Any]()])
///     // [1, 2, 3]
func filterIntegers(_ values: [Any]) -> [Int] {
    return values.compactMap { $0 as? Int }
}
