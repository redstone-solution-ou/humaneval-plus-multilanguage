/// You are given a positive integer `n`. Consider the integer array `a` of length `n`
/// where, for each `i` (1 ≤ i ≤ n), `a[i] = i * i - i + 1`.
///
/// Returns the number of triples `(a[i], a[j], a[k])` of `a` where `i < j < k`
/// and `a[i] + a[j] + a[k]` is a multiple of 3.
///
/// Note that the indices in this description start at 1.
///
/// Example:
///
///     getMaxTriples(5) // 1
///
/// Explanation: `a = [1, 3, 7, 13, 21]`, and the only valid triple is `(1, 7, 13)`.
///
/// - Parameter n: The length of the array, a positive integer.
/// - Returns: The number of valid triples.
func getMaxTriples(_ n: Int) -> Int {
    // a[i] is a multiple of 3 when i % 3 == 2, and otherwise a[i] % 3 == 1.
    // A sum of three such values is a multiple of 3 only when all three
    // remainders are equal.
    let zeros = (n + 1) / 3
    let ones = n - zeros
    return tripleCount(zeros) + tripleCount(ones)
}

/// Returns the number of ways to choose 3 items from `m` items.
private func tripleCount(_ m: Int) -> Int {
    guard m >= 3 else { return 0 }
    return m * (m - 1) * (m - 2) / 6
}
