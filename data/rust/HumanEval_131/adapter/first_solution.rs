/// Given a positive integer `n`, returns the product of its odd digits.
///
/// Returns `0` if all digits are even.
///
/// # Examples
///
/// ```
/// assert_eq!(digits(1), 1);
/// assert_eq!(digits(4), 0);
/// assert_eq!(digits(235), 15);
/// ```
pub fn digits(n: i64) -> i64 {
    let mut rest = n;
    let mut product: Option<i64> = None;
    while rest > 0 {
        let digit = rest % 10;
        if digit % 2 == 1 {
            product = Some(product.unwrap_or(1) * digit);
        }
        rest /= 10;
    }
    product.unwrap_or(0)
}
