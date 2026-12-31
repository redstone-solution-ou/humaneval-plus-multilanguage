use std::collections::HashMap;

/// Removes every element that occurs more than once in a slice of integers.
///
/// All occurrences of a repeated element are removed, and the elements that
/// are left keep the same order as in the input.
///
/// # Examples
///
/// ```
/// assert_eq!(remove_duplicates(&[1, 2, 3, 2, 4]), vec![1, 3, 4]);
/// ```
pub fn remove_duplicates(numbers: &[i64]) -> Vec<i64> {
    let mut counts: HashMap<i64, usize> = HashMap::new();
    for &n in numbers {
        *counts.entry(n).or_insert(0) += 1;
    }
    numbers
        .iter()
        .copied()
        .filter(|n| counts[n] == 1)
        .collect()
}
