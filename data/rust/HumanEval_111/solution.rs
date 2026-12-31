use std::collections::HashMap;

/// Given a string of single letters separated by spaces, returns a map from
/// the most repeated letter to its number of occurrences.
///
/// If several letters share the highest count, the map contains all of them.
/// If the string has no letters, the map is empty.
///
/// The separator is the space character `' '`, which is never counted as a
/// letter. The text may be non-ASCII: a letter is one Unicode code point
/// (a `char`), not a byte or a UTF-16 unit.
///
/// # Examples
///
/// ```
/// assert_eq!(histogram("a b c"), HashMap::from([('a', 1), ('b', 1), ('c', 1)]));
/// assert_eq!(histogram("a b b a"), HashMap::from([('a', 2), ('b', 2)]));
/// assert_eq!(histogram("a b c a b"), HashMap::from([('a', 2), ('b', 2)]));
/// assert_eq!(histogram("b b b b a"), HashMap::from([('b', 4)]));
/// assert_eq!(histogram(""), HashMap::new());
/// ```
pub fn histogram(test: &str) -> HashMap<char, i64> {
    let mut counts: HashMap<char, i64> = HashMap::new();
    for letter in test.chars().filter(|&c| c != ' ') {
        *counts.entry(letter).or_insert(0) += 1;
    }
    let max = counts.values().copied().max().unwrap_or(0);
    counts.retain(|_, count| *count == max);
    counts
}
