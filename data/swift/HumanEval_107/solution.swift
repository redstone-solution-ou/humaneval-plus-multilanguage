/// Returns whether the decimal digits of a positive integer read the same
/// forwards and backwards.
private func isPalindrome(_ value: Int) -> Bool {
    var reversed = 0
    var remaining = value
    while remaining > 0 {
        reversed = reversed * 10 + remaining % 10
        remaining /= 10
    }
    return reversed == value
}

/// Counts the even and the odd integer palindromes in the range `1...n`.
///
/// A palindrome is an integer whose decimal digits read the same forwards
/// and backwards.
///
/// Example 1:
///
///     evenOddPalindrome(3) // (even: 1, odd: 2)
///
/// The integer palindromes are 1, 2, 3. One of them is even, and two of them
/// are odd.
///
/// Example 2:
///
///     evenOddPalindrome(12) // (even: 4, odd: 6)
///
/// The integer palindromes are 1, 2, 3, 4, 5, 6, 7, 8, 9, 11. Four of them are
/// even, and six of them are odd.
///
/// - Parameter n: The inclusive upper bound of the range, a positive integer
///   with `1 <= n <= 1000`.
/// - Returns: A tuple with the number of even palindromes and the number of odd
///   palindromes, in that order.
func evenOddPalindrome(_ n: Int) -> (even: Int, odd: Int) {
    var even = 0
    var odd = 0
    var value = 1
    while value <= n {
        if isPalindrome(value) {
            if value % 2 == 0 {
                even += 1
            } else {
                odd += 1
            }
        }
        value += 1
    }
    return (even: even, odd: odd)
}
