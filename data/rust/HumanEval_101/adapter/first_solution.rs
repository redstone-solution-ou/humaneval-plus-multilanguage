/// Splits a string of words separated by commas or whitespace, and returns
/// the words in order.
///
/// Consecutive separators count as one, so the result never contains empty
/// words. A string without words gives an empty vector.
///
/// # Examples
///
/// ```
/// assert_eq!(
///     words_string("Hi, my name is John"),
///     ["Hi", "my", "name", "is", "John"]
/// );
/// assert_eq!(
///     words_string("One, two, three, four, five, six"),
///     ["One", "two", "three", "four", "five", "six"]
/// );
/// ```
pub fn words_string(s: &str) -> Vec<&str> {
    s.split(|c: char| c == ',' || c.is_whitespace())
        .filter(|word| !word.is_empty())
        .collect()
}
