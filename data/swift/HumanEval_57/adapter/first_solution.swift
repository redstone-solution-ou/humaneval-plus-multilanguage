/// Returns `true` if the elements of the list are monotonically increasing or decreasing.
///
/// Examples:
/// ```swift
/// monotonic([1, 2, 4, 20])   // true
/// monotonic([1, 20, 4, 10])  // false
/// monotonic([4, 1, 0, -10])  // true
/// ```
func monotonic(_ list: [Int]) -> Bool {
    let pairs = zip(list, list.dropFirst())
    return pairs.allSatisfy { $0 <= $1 } || pairs.allSatisfy { $0 >= $1 }
}
