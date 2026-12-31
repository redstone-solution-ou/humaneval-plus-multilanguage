/// Inserts the number `delimiter` between every two consecutive elements of `numbers`.
///
/// # Examples
///
/// ```
/// assert_eq!(intersperse(&[], 4), vec![]);
/// assert_eq!(intersperse(&[1, 2, 3], 4), vec![1, 4, 2, 4, 3]);
/// ```
pub fn intersperse(numbers: &[i64], delimiter: i64) -> Vec<i64> {
    let mut result = Vec::with_capacity(numbers.len() * 2);
    for (i, &n) in numbers.iter().enumerate() {
        if i > 0 {
            result.push(delimiter);
        }
        result.push(n);
    }
    result
}
