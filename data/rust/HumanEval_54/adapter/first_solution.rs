use std::collections::HashSet;

/// Checks whether two words have the same characters.
///
/// Only the set of distinct characters matters: the order of the characters
/// and the number of times each one occurs are ignored.
///
/// # Examples
///
/// ```
/// assert_eq!(same_chars("eabcdzzzz", "dddzzzzzzzddeddabc"), true);
/// assert_eq!(same_chars("abcd", "dddddddabc"), true);
/// assert_eq!(same_chars("dddddddabc", "abcd"), true);
/// assert_eq!(same_chars("eabcd", "dddddddabc"), false);
/// assert_eq!(same_chars("abcd", "dddddddabce"), false);
/// assert_eq!(same_chars("eabcdzzzz", "dddzzzzzzzddddabc"), false);
/// ```
pub fn same_chars(s0: &str, s1: &str) -> bool {
    let set0: HashSet<char> = s0.chars().collect();
    let set1: HashSet<char> = s1.chars().collect();
    set0 == set1
}
