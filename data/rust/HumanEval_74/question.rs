/// Returns whichever of the two lists of strings has the smaller total number
/// of characters, summed over all the strings of the list.
///
/// If the two lists have the same total number of characters, returns `lst1`.
///
/// The strings may contain non-ASCII text. A character is a Unicode code point
/// (a `char`), not a byte.
///
/// # Examples
///
/// ```
/// assert!(total_match(&[], &[]).is_empty());
/// assert_eq!(total_match(&["hi", "admin"], &["hI", "Hi"]), ["hI", "Hi"]);
/// assert_eq!(
///     total_match(&["hi", "admin"], &["hi", "hi", "admin", "project"]),
///     ["hi", "admin"]
/// );
/// assert_eq!(
///     total_match(&["hi", "admin"], &["hI", "hi", "hi"]),
///     ["hI", "hi", "hi"]
/// );
/// assert_eq!(total_match(&["4"], &["1", "2", "3", "4", "5"]), ["4"]);
/// ```
pub fn total_match<'a>(lst1: &'a [&'a str], lst2: &'a [&'a str]) -> &'a [&'a str] {
    todo!()
}
