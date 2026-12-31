/// Given an integer, returns a tuple with the number of even and odd decimal
/// digits, respectively.
///
/// # Examples
///
/// ```
/// assert_eq!(even_odd_count(-12), (1, 1));
/// assert_eq!(even_odd_count(123), (1, 2));
/// ```
pub fn even_odd_count(num: i64) -> (i64, i64) {
    // `unsigned_abs` is also correct for `i64::MIN`.
    let mut rest = num.unsigned_abs();
    let mut even = 0;
    let mut odd = 0;
    // The body runs at least once, so 0 counts as one even digit.
    loop {
        if rest % 2 == 0 {
            even += 1;
        } else {
            odd += 1;
        }
        rest /= 10;
        if rest == 0 {
            return (even, odd);
        }
    }
}
