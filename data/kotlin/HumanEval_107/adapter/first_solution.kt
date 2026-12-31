/**
 * Given a positive integer [n], returns a pair with the number of even and the number of odd
 * integer palindromes that fall within the range `1..n` (inclusive).
 *
 * Example 1:
 *
 *     evenOddPalindrome(3L) // (1, 2)
 *
 * The integer palindromes are 1, 2, 3. One of them is even, and two of them are odd.
 *
 * Example 2:
 *
 *     evenOddPalindrome(12L) // (4, 6)
 *
 * The integer palindromes are 1, 2, 3, 4, 5, 6, 7, 8, 9, 11. Four of them are even, and six of
 * them are odd.
 *
 * Notes:
 * 1. `1 <= n <= 1000`
 * 2. The first component of the result is the number of even palindromes, and the second
 *    component is the number of odd palindromes.
 */
fun evenOddPalindrome(n: Long): Pair<Long, Long> {
    var even = 0L
    var odd = 0L
    for (i in 1L..n) {
        if (isPalindrome(i)) {
            if (i % 2L == 0L) even++ else odd++
        }
    }
    return Pair(even, odd)
}

private fun isPalindrome(value: Long): Boolean {
    val digits = value.toString()
    return digits == digits.reversed()
}
