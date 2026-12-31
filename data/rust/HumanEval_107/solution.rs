/// Given a positive integer `n`, returns a tuple with the number of even and
/// odd integer palindromes that fall within the range `1..=n`.
///
/// The first element of the tuple is the number of even palindromes, and the
/// second element is the number of odd palindromes.
///
/// # Constraints
///
/// `1 <= n <= 1000`
///
/// # Examples
///
/// ```
/// // The integer palindromes are 1, 2, 3.
/// // One of them is even, and two of them are odd.
/// assert_eq!(even_odd_palindrome(3), (1, 2));
///
/// // The integer palindromes are 1, 2, 3, 4, 5, 6, 7, 8, 9, 11.
/// // Four of them are even, and six of them are odd.
/// assert_eq!(even_odd_palindrome(12), (4, 6));
/// ```
pub fn even_odd_palindrome(n: i64) -> (i64, i64) {
    (1..=n)
        .filter(|&value| is_palindrome(value))
        .fold((0, 0), |(even, odd), value| {
            if value % 2 == 0 {
                (even + 1, odd)
            } else {
                (even, odd + 1)
            }
        })
}

/// Returns whether the decimal digits of `value` read the same both ways.
fn is_palindrome(value: i64) -> bool {
    let digits = value.to_string();
    digits.bytes().eq(digits.bytes().rev())
}
