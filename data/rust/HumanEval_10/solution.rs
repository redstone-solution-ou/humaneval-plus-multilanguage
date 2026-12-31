/// Tests whether the given string is a palindrome.
fn is_palindrome(string: &str) -> bool {
    string.chars().eq(string.chars().rev())
}

/// Finds the shortest palindrome that begins with the supplied string.
///
/// The idea of the algorithm is simple:
/// - Find the longest suffix of the supplied string that is a palindrome.
/// - Append to the end of the string the reverse of the prefix that comes
///   before the palindromic suffix.
///
/// Characters are Unicode scalar values (`char`).
///
/// # Examples
///
/// ```
/// assert_eq!(make_palindrome(""), "");
/// assert_eq!(make_palindrome("cat"), "catac");
/// assert_eq!(make_palindrome("cata"), "catac");
/// ```
pub fn make_palindrome(string: &str) -> String {
    let start = string
        .char_indices()
        .map(|(i, _)| i)
        .find(|&i| is_palindrome(&string[i..]))
        .unwrap_or(0);
    string
        .chars()
        .chain(string[..start].chars().rev())
        .collect()
}
