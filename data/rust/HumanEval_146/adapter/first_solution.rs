/// Returns the number of elements of `nums` that are greater than 10 and
/// whose first and last digits are both odd (1, 3, 5, 7, 9).
///
/// # Examples
///
/// ```
/// assert_eq!(special_filter(&[15, -73, 14, -15]), 1);
/// assert_eq!(special_filter(&[33, -2, -3, 45, 21, 109]), 2);
/// ```
pub fn special_filter(nums: &[i64]) -> usize {
    nums.iter()
        .filter(|&&n| n > 10 && n % 2 == 1 && first_digit(n) % 2 == 1)
        .count()
}

/// Returns the first decimal digit of a non-negative number.
fn first_digit(mut n: i64) -> i64 {
    while n >= 10 {
        n /= 10;
    }
    n
}
