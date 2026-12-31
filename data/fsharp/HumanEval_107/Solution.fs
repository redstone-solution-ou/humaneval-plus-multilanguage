module Solution

/// Returns true when the decimal digits of a positive integer read the same in both directions.
let private isPalindrome (x: int64) : bool =
    let rec reverse acc rest =
        if rest = 0L then acc
        else reverse (acc * 10L + rest % 10L) (rest / 10L)
    reverse 0L x = x

/// <summary>
/// Given a positive integer <c>n</c>, returns a tuple with the number of even and
/// the number of odd integer palindromes that fall within the range 1 to <c>n</c>, inclusive.
/// </summary>
/// <remarks>
/// Example 1:
///
///     evenOddPalindrome 3L = (1L, 2L)
///
/// The integer palindromes are 1, 2, 3. One of them is even, and two of them are odd.
///
/// Example 2:
///
///     evenOddPalindrome 12L = (4L, 6L)
///
/// The integer palindromes are 1, 2, 3, 4, 5, 6, 7, 8, 9, 11. Four of them are even,
/// and six of them are odd.
///
/// Notes:
/// 1. 1 &lt;= n &lt;= 10^3
/// 2. The returned tuple has the number of even and odd integer palindromes, respectively.
/// </remarks>
let evenOddPalindrome (n: int64) : int64 * int64 =
    let rec count even odd i =
        if i > n then (even, odd)
        elif not (isPalindrome i) then count even odd (i + 1L)
        elif i % 2L = 0L then count (even + 1L) odd (i + 1L)
        else count even (odd + 1L) (i + 1L)
    count 0L 0L 1L
