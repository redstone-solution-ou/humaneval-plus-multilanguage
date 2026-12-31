/// Returns the product of the odd digits of a positive integer.
///
/// Returns 0 if all the digits are even.
///
/// For example:
/// ```swift
/// digits(1)   // 1
/// digits(4)   // 0
/// digits(235) // 15
/// ```
///
/// - Parameter n: A positive integer.
/// - Returns: The product of the odd decimal digits of `n`, or 0 if `n` has no odd digit.
func digits(_ n: Int) -> Int {
    var remaining = n
    var product = 1
    var hasOddDigit = false
    while remaining > 0 {
        let digit = remaining % 10
        if digit % 2 == 1 {
            product *= digit
            hasOddDigit = true
        }
        remaining /= 10
    }
    return hasOddDigit ? product : 0
}
