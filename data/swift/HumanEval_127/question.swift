/// Determines whether the length of the intersection of two intervals is a prime number.
///
/// Each interval is a pair of integers, for example `(start: 1, end: 2)`.
/// The intervals are closed, which means that the interval `(start, end)`
/// includes both `start` and `end`.
/// For each given interval, it is assumed that its start is less than or equal to its end.
///
/// For example, the intersection of the intervals `(1, 3)` and `(2, 4)` is `(2, 3)`.
/// Its length is 1, which is not a prime number.
///
/// Examples:
/// ```swift
/// intersection((1, 2), (2, 3))     // "NO"
/// intersection((-1, 1), (0, 4))    // "NO"
/// intersection((-3, -1), (-5, 5))  // "YES"
/// ```
///
/// - Parameters:
///   - interval1: The first closed interval.
///   - interval2: The second closed interval.
/// - Returns: `"YES"` if the length of the intersection is a prime number, otherwise `"NO"`.
///   If the two intervals don't intersect, the result is `"NO"`.
func intersection(_ interval1: (start: Int, end: Int), _ interval2: (start: Int, end: Int)) -> String {
    fatalError("not implemented")
}
