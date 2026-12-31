/// Returns `true` if the given number is the product of exactly three prime
/// numbers (not necessarily distinct), and `false` otherwise.
///
/// - Parameter a: The number to check. It is less than 100, and may be negative or zero.
/// - Returns: Whether `a` is the product of three primes.
///
/// Example:
/// ```swift
/// isMultiplyPrime(30) == true  // 30 = 2 * 3 * 5
/// ```
func isMultiplyPrime(_ a: Int) -> Bool {
    guard a >= 8 else { return false }
    var remaining = a
    var factorCount = 0
    var divisor = 2
    while divisor * divisor <= remaining {
        while remaining % divisor == 0 {
            remaining /= divisor
            factorCount += 1
        }
        divisor += 1
    }
    if remaining > 1 {
        factorCount += 1
    }
    return factorCount == 3
}
