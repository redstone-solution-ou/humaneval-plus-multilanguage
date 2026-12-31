/// Returns the count of the `n`-digit positive integers that start or end with 1.
///
/// The inputs are such that the result fits in an `Int`.
///
/// - Parameter n: The number of digits, a positive integer.
/// - Returns: The count of the `n`-digit positive integers whose first digit
///   or last digit (or both) is 1.
func startsOneEnds(_ n: Int) -> Int {
    if n == 1 {
        return 1
    }
    // Start with 1: 10^(n-1). End with 1: 9 * 10^(n-2). Both: 10^(n-2).
    // The total is 18 * 10^(n-2).
    var count = 18
    for _ in 0..<(n - 2) {
        count *= 10
    }
    return count
}
