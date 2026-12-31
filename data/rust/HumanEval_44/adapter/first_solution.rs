/// Converts the non-negative number `x` to the given numerical base and
/// returns its string representation.
///
/// `base` is at least 2 and less than 10. The representation of zero is `"0"`.
///
/// # Examples
///
/// ```
/// assert_eq!(change_base(8, 3), "22");
/// assert_eq!(change_base(8, 2), "1000");
/// assert_eq!(change_base(7, 2), "111");
/// ```
pub fn change_base(x: i64, base: i64) -> String {
    if x == 0 {
        return "0".to_string();
    }
    let mut rest = x;
    let mut digits = Vec::new();
    while rest > 0 {
        digits.push(char::from(b'0' + (rest % base) as u8));
        rest /= base;
    }
    digits.iter().rev().collect()
}
