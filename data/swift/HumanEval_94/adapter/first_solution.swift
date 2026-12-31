/// Finds the largest prime value in a list of integers and returns the sum of its digits.
///
/// Examples:
///
/// ```swift
/// largestPrimeDigitSum([0, 3, 2, 1, 3, 5, 7, 4, 5, 5, 5, 2, 181, 32, 4, 32, 3, 2, 32, 324, 4, 3]) // 10
/// largestPrimeDigitSum([1, 0, 1, 8, 2, 4597, 2, 1, 3, 40, 1, 2, 1, 2, 4, 2, 5, 1]) // 25
/// largestPrimeDigitSum([1, 3, 1, 32, 5107, 34, 83278, 109, 163, 23, 2323, 32, 30, 1, 9, 3]) // 13
/// largestPrimeDigitSum([0, 724, 32, 71, 99, 32, 6, 0, 5, 91, 83, 0, 5, 6]) // 11
/// largestPrimeDigitSum([0, 81, 12, 3, 1, 21]) // 3
/// largestPrimeDigitSum([0, 8, 1, 2, 1, 7]) // 7
/// ```
///
/// - Parameter numbers: The integers to search. They may include negative values,
///   and you may assume that at least one of them is prime.
/// - Returns: The sum of the decimal digits of the largest prime in `numbers`.
func largestPrimeDigitSum(_ numbers: [Int]) -> Int {
    // Check the candidates from the largest down, so the first prime is the answer.
    let candidates = Set(numbers).sorted(by: >)
    guard var remaining = candidates.first(where: isPrime) else { return 0 }

    var sum = 0
    while remaining > 0 {
        sum += remaining % 10
        remaining /= 10
    }
    return sum
}

/// Returns whether `n` is prime, by trial division with divisors of the form 6k ± 1.
private func isPrime(_ n: Int) -> Bool {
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
