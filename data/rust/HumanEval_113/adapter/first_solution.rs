/// Given a slice of strings, where each string consists of only digits, returns a vector
/// of strings.
///
/// Each element `i` of the output should be `"the number of odd elements in the
/// string i of the input."` (on a single line), where all the i's should be replaced
/// by the number of odd digits in the i'th string of the input.
///
/// # Examples
///
/// ```
/// assert_eq!(
///     odd_count(&["1234567"]),
///     vec!["the number of odd elements 4n the str4ng 4 of the 4nput."]
/// );
/// assert_eq!(
///     odd_count(&["3", "11111111"]),
///     vec![
///         "the number of odd elements 1n the str1ng 1 of the 1nput.",
///         "the number of odd elements 8n the str8ng 8 of the 8nput.",
///     ]
/// );
/// ```
pub fn odd_count(lst: &[&str]) -> Vec<String> {
    lst.iter()
        .map(|s| {
            let n = s
                .chars()
                .filter(|c| matches!(c, '1' | '3' | '5' | '7' | '9'))
                .count();
            format!("the number of odd elements {n}n the str{n}ng {n} of the {n}nput.")
        })
        .collect()
}
