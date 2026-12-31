/// Returns the number of even and odd decimal digits of an integer.
///
/// The sign of the number is ignored, and `0` has a single even digit.
///
/// Examples:
/// ```swift
/// evenOddCount(-12) // (even: 1, odd: 1)
/// evenOddCount(123) // (even: 1, odd: 2)
/// ```
///
/// - Parameter num: The integer whose digits are counted.
/// - Returns: A tuple with the number of even digits and the number of odd digits.
func evenOddCount(_ num: Int) -> (even: Int, odd: Int) {
    // `magnitude` is a UInt, so it is also safe for Int.min.
    var remaining = num.magnitude
    var even = 0
    var odd = 0
    repeat {
        if remaining % 2 == 0 {
            even += 1
        } else {
            odd += 1
        }
        remaining /= 10
    } while remaining > 0
    return (even: even, odd: odd)
}
