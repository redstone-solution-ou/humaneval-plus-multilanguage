/// Builds a pile of `n` levels of stones, where `n` is a positive integer.
///
/// The first level has `n` stones.
/// The number of stones in the next level is:
/// - the next odd number if `n` is odd.
/// - the next even number if `n` is even.
///
/// Returns the number of stones in each level in an array, where the element
/// at index `i` represents the number of stones in level `i + 1`.
///
/// Examples:
/// ```
/// makeAPile(3) // [3, 5, 7]
/// ```
func makeAPile(_ n: Int) -> [Int] {
    guard n > 0 else { return [] }
    return (0..<n).map { n + 2 * $0 }
}
