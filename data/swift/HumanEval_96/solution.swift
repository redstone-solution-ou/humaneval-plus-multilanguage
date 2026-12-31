import Foundation

/// Returns all the prime numbers that are strictly less than `n`, in ascending order.
///
/// Examples:
///
///     countUpTo(5)  // [2, 3]
///     countUpTo(11) // [2, 3, 5, 7]
///     countUpTo(0)  // []
///     countUpTo(20) // [2, 3, 5, 7, 11, 13, 17, 19]
///     countUpTo(1)  // []
///     countUpTo(18) // [2, 3, 5, 7, 11, 13, 17]
///
/// - Parameter n: A non-negative integer, the exclusive upper bound.
/// - Returns: The primes less than `n`, or an empty array if there are none.
func countUpTo(_ n: Int) -> [Int] {
    guard n > 2 else { return [] }
    var isComposite = [Bool](repeating: false, count: n)
    var primes: [Int] = []
    for candidate in 2..<n where !isComposite[candidate] {
        primes.append(candidate)
        // The first check avoids an overflow of the square.
        if candidate <= (n - 1) / candidate {
            for multiple in stride(from: candidate * candidate, to: n, by: candidate) {
                isComposite[multiple] = true
            }
        }
    }
    return primes
}
