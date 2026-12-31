/// A number in the input list: either an integer or a floating-point value.
#[derive(Debug, Clone, Copy, PartialEq)]
pub enum Number {
    Int(i64),
    Float(f64),
}

/// Given a list of numbers, returns the sum of squares of the numbers
/// in the list that are odd. Ignores numbers that are negative or not integers.
///
/// Every `Number::Float` counts as "not an integer", even when it has no
/// fractional part (for example `Number::Float(3.0)`).
///
/// If the input list is empty, returns 0.
///
/// # Examples
///
/// ```
/// use Number::{Float, Int};
///
/// // 1 + 9 + 0 + 0 = 10
/// assert_eq!(double_the_difference(&[Int(1), Int(3), Int(2), Int(0)]), 10);
/// assert_eq!(double_the_difference(&[Int(-1), Int(-2), Int(0)]), 0);
/// assert_eq!(double_the_difference(&[Int(9), Int(-2)]), 81);
/// assert_eq!(double_the_difference(&[Int(0)]), 0);
/// assert_eq!(double_the_difference(&[Float(3.0), Int(5)]), 25);
/// ```
pub fn double_the_difference(lst: &[Number]) -> i64 {
    lst.iter()
        .map(|&x| match x {
            Number::Int(n) if n > 0 && n % 2 != 0 => n * n,
            _ => 0,
        })
        .sum()
}
