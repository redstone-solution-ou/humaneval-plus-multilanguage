/// Returns `true` if there are three elements at distinct positions in
/// `numbers` that sum to zero, and `false` otherwise.
///
/// The same value may be used more than once if it occurs at several positions.
///
/// # Examples
///
/// ```
/// assert_eq!(triples_sum_to_zero(&[1, 3, 5, 0]), false);
/// assert_eq!(triples_sum_to_zero(&[1, 3, -2, 1]), true);
/// assert_eq!(triples_sum_to_zero(&[1, 2, 3, 7]), false);
/// assert_eq!(triples_sum_to_zero(&[2, 4, -5, 3, 9, 7]), true);
/// assert_eq!(triples_sum_to_zero(&[1]), false);
/// ```
pub fn triples_sum_to_zero(numbers: &[i64]) -> bool {
    for (i, &a) in numbers.iter().enumerate() {
        for (j, &b) in numbers.iter().enumerate().skip(i + 1) {
            if numbers[j + 1..].iter().any(|&c| a + b + c == 0) {
                return true;
            }
        }
    }
    false
}
