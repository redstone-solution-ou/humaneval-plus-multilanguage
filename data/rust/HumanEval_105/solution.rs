/// Given a slice of integers, sorts the integers that are between 1 and 9 inclusive,
/// reverses the resulting sequence, and then replaces each digit by its corresponding
/// name from "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine".
///
/// Any number outside the range 1 to 9 is ignored. If the slice is empty, the result
/// is an empty vector.
///
/// # Examples
///
/// ```
/// // sorted:   [1, 1, 2, 2, 3, 4, 5, 8]
/// // reversed: [8, 5, 4, 3, 2, 2, 1, 1]
/// assert_eq!(
///     by_length(&[2, 1, 1, 4, 5, 8, 2, 3]),
///     ["Eight", "Five", "Four", "Three", "Two", "Two", "One", "One"]
/// );
///
/// // An empty slice gives an empty vector.
/// assert!(by_length(&[]).is_empty());
///
/// // Numbers outside 1 to 9 are ignored.
/// assert_eq!(by_length(&[1, -1, 55]), ["One"]);
/// ```
pub fn by_length(arr: &[i64]) -> Vec<&'static str> {
    const NAMES: [&str; 9] = [
        "One", "Two", "Three", "Four", "Five", "Six", "Seven", "Eight", "Nine",
    ];

    let mut digits: Vec<i64> = arr
        .iter()
        .copied()
        .filter(|n| (1..=9).contains(n))
        .collect();
    digits.sort_unstable_by(|a, b| b.cmp(a));
    digits.into_iter().map(|n| NAMES[(n - 1) as usize]).collect()
}
