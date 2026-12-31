/// Returns the number of times the digit 7 appears in the non-negative integers
/// less than `n` which are divisible by 11 or 13.
///
/// # Examples
///
/// ```
/// assert_eq!(fizz_buzz(50), 0);
/// assert_eq!(fizz_buzz(78), 2);
/// assert_eq!(fizz_buzz(79), 3);
/// ```
pub fn fizz_buzz(n: i64) -> i64 {
    (0..n)
        .filter(|i| i % 11 == 0 || i % 13 == 0)
        .map(count_sevens)
        .sum()
}

/// Counts the digits equal to 7 in the decimal form of a non-negative integer.
fn count_sevens(mut value: i64) -> i64 {
    let mut count = 0;
    while value > 0 {
        if value % 10 == 7 {
            count += 1;
        }
        value /= 10;
    }
    count
}
