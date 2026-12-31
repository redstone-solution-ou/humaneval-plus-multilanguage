/// Returns `true` if the length of `string` is a prime number, and `false`
/// otherwise.
///
/// The length is the number of characters (`char`s) in the string, not the
/// number of bytes.
///
/// # Examples
///
/// ```
/// assert_eq!(prime_length("Hello"), true);
/// assert_eq!(prime_length("abcdcba"), true);
/// assert_eq!(prime_length("kittens"), true);
/// assert_eq!(prime_length("orange"), false);
/// ```
pub fn prime_length(string: &str) -> bool {
    is_prime(string.chars().count())
}

fn is_prime(n: usize) -> bool {
    n >= 2 && (2..).take_while(|d| d * d <= n).all(|d| n % d != 0)
}
