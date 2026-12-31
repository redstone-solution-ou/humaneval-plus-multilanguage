/// Takes two strings `a` and `b` consisting only of `1`s and `0`s.
/// Performs a binary XOR on these inputs and returns the result, also as a string.
///
/// # Examples
///
/// ```
/// assert_eq!(string_xor("010", "110"), "100");
/// ```
pub fn string_xor(a: &str, b: &str) -> String {
    a.chars()
        .zip(b.chars())
        .map(|(x, y)| if x == y { '0' } else { '1' })
        .collect()
}
