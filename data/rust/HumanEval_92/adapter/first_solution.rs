/// A number that is either an integer or a floating-point value.
#[derive(Debug, Clone, Copy, PartialEq)]
pub enum Number {
    Int(i64),
    Float(f64),
}

/// Takes 3 numbers.
///
/// Returns `true` if one of the numbers is equal to the sum of the other two,
/// and all numbers are integers. Returns `false` in any other case.
///
/// Only a `Number::Int` counts as an integer: a `Number::Float` does not,
/// even when its fractional part is zero (for example `Number::Float(3.0)`).
/// The integers can be any `i64` values, and the sums are the exact
/// mathematical sums, even when they do not fit in an `i64`.
///
/// # Examples
///
/// ```
/// use Number::{Float, Int};
///
/// assert_eq!(any_int(Int(5), Int(2), Int(7)), true);
/// assert_eq!(any_int(Int(3), Int(2), Int(2)), false);
/// assert_eq!(any_int(Int(3), Int(-2), Int(1)), true);
/// assert_eq!(any_int(Float(3.6), Float(-2.2), Int(2)), false);
/// ```
pub fn any_int(x: Number, y: Number, z: Number) -> bool {
    match (x, y, z) {
        (Number::Int(x), Number::Int(y), Number::Int(z)) => {
            // Widen to i128 so that the sums cannot overflow.
            let (x, y, z) = (i128::from(x), i128::from(y), i128::from(z));
            x + y == z || x + z == y || y + z == x
        }
        _ => false,
    }
}
