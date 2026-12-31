/// Returns the value of `x` if `n` is a prime number, and the value of `y` otherwise.
///
/// Examples:
/// ```swift
/// xOrY(7, 34, 12) == 34
/// xOrY(15, 8, 5) == 5
/// ```
func xOrY(_ n: Int, _ x: Int, _ y: Int) -> Int {
    return isPrime(n) ? x : y
}

private func isPrime(_ n: Int) -> Bool {
    if n < 2 { return false }
    if n < 4 { return true }
    if n % 2 == 0 { return false }
    var divisor = 3
    while divisor <= n / divisor {
        if n % divisor == 0 { return false }
        divisor += 2
    }
    return true
}
