/// Returns the largest prime factor of `n`.
///
/// - Precondition: `n > 1`, and `n` is not a prime.
///
/// Examples:
/// ```swift
/// largestPrimeFactor(13195) // 29
/// largestPrimeFactor(2048) // 2
/// ```
func largestPrimeFactor(_ n: Int) -> Int {
    var remaining = n
    var largest = 1
    var factor = 2
    while factor <= remaining / factor {
        if remaining % factor == 0 {
            largest = factor
            remaining /= factor
        } else {
            factor += 1
        }
    }
    return remaining > 1 ? remaining : largest
}
