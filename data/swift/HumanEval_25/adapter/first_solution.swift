/// Returns the prime factors of the given integer, ordered from smallest to largest.
///
/// Each factor is listed as many times as it appears in the factorization,
/// so the product of all the returned factors is equal to `n`.
///
/// ```swift
/// factorize(8)   // [2, 2, 2]
/// factorize(25)  // [5, 5]
/// factorize(70)  // [2, 5, 7]
/// ```
func factorize(_ n: Int) -> [Int] {
    var factors: [Int] = []
    var remaining = n
    var divisor = 2
    while divisor <= remaining / divisor {
        if remaining % divisor == 0 {
            factors.append(divisor)
            remaining /= divisor
        } else {
            divisor += 1
        }
    }
    if remaining > 1 {
        factors.append(remaining)
    }
    return factors
}
