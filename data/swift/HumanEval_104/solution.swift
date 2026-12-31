/// Returns the elements of `x` that have no even digit, sorted in increasing order.
///
/// - Parameter x: An array of positive integers.
/// - Returns: The elements of `x` whose decimal digits are all odd, in increasing order.
///
/// Examples:
/// ```swift
/// uniqueDigits([15, 33, 1422, 1])     // [1, 15, 33]
/// uniqueDigits([152, 323, 1422, 10])  // []
/// ```
func uniqueDigits(_ x: [Int]) -> [Int] {
    return x.filter(hasOnlyOddDigits).sorted()
}

/// Returns whether every decimal digit of the positive integer `n` is odd.
private func hasOnlyOddDigits(_ n: Int) -> Bool {
    var rest = n
    while rest > 0 {
        if rest % 2 == 0 {
            return false
        }
        rest /= 10
    }
    return true
}
