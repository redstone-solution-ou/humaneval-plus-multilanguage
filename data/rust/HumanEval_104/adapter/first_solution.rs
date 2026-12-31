/// Given a slice of positive integers `x`, returns a sorted vector of all
/// elements that do not have any even digit.
///
/// Note: the returned vector should be sorted in increasing order.
///
/// # Examples
///
/// ```
/// assert_eq!(unique_digits(&[15, 33, 1422, 1]), vec![1, 15, 33]);
/// assert_eq!(unique_digits(&[152, 323, 1422, 10]), vec![]);
/// ```
pub fn unique_digits(x: &[i64]) -> Vec<i64> {
    let mut result: Vec<i64> = x
        .iter()
        .copied()
        .filter(|&n| has_only_odd_digits(n))
        .collect();
    result.sort_unstable();
    result
}

fn has_only_odd_digits(mut n: i64) -> bool {
    if n == 0 {
        return false;
    }
    while n != 0 {
        if n % 2 == 0 {
            return false;
        }
        n /= 10;
    }
    true
}
