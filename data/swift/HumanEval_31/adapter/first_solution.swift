import Foundation

/// Returns `true` if the given number is prime, and `false` otherwise.
///
/// Examples:
///
///     isPrime(6)      // false
///     isPrime(101)    // true
///     isPrime(11)     // true
///     isPrime(13441)  // true
///     isPrime(61)     // true
///     isPrime(4)      // false
///     isPrime(1)      // false
func isPrime(_ n: Int) -> Bool {
    if n < 2 { return false }
    if n < 4 { return true }
    if n % 2 == 0 || n % 3 == 0 { return false }
    var divisor = 5
    while divisor <= n / divisor {
        if n % divisor == 0 || n % (divisor + 2) == 0 { return false }
        divisor += 6
    }
    return true
}
