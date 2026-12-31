/// Returns the Brazilian factorial of `n`.
///
/// The Brazilian factorial is defined as:
///
///     brazilianFactorial(n) = n! * (n-1)! * (n-2)! * ... * 1!
///
/// where `n > 0`.
///
/// For example:
///
///     specialFactorial(4) // 288
///
/// - Parameter n: A positive integer, small enough that the result fits in an `Int`.
/// - Returns: The special factorial of `n`.
func specialFactorial(_ n: Int) -> Int {
    var factorial = 1
    var result = 1
    var i = 1
    while i <= n {
        factorial *= i
        result *= factorial
        i += 1
    }
    return result
}
