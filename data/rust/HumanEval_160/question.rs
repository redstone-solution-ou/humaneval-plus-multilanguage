/// Given two slices, `operator` and `operand`, where the first holds basic
/// algebra operations and the second holds integers, builds the algebraic
/// expression from them and returns the value of this expression.
///
/// The basic algebra operations:
///
/// - Addition (`+`)
/// - Subtraction (`-`)
/// - Multiplication (`*`)
/// - Floor division (`//`)
/// - Exponentiation (`**`)
///
/// The usual precedence applies: `**` binds tightest and is right-associative,
/// then come `*` and `//`, then `+` and `-`, which are left-associative.
///
/// # Examples
///
/// ```
/// // 2 + 3 * 4 - 5 = 9
/// assert_eq!(do_algebra(&["+", "*", "-"], &[2, 3, 4, 5]), 9);
/// ```
///
/// # Notes
///
/// - The length of `operator` is equal to the length of `operand` minus one.
/// - `operand` holds non-negative integers.
/// - `operator` has at least one operator, and `operand` has at least two
///   operands.
/// - The expression never divides by zero.
/// - The final result fits in an `i64`, but intermediate values may not fit in
///   any primitive integer type.
pub fn do_algebra(operator: &[&str], operand: &[i64]) -> i64 {
    todo!()
}
