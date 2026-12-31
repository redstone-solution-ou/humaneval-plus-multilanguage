/// Returns `true` if the number `x` is a simple power of `n`, and `false` otherwise.
///
/// `x` is a simple power of `n` if `n.pow(k) == x` for some integer `k >= 0`.
/// Both `x` and `n` can be any `i128` value, including zero and negative numbers.
///
/// # Examples
///
/// ```
/// assert_eq!(is_simple_power(1, 4), true);
/// assert_eq!(is_simple_power(2, 2), true);
/// assert_eq!(is_simple_power(8, 2), true);
/// assert_eq!(is_simple_power(3, 2), false);
/// assert_eq!(is_simple_power(3, 1), false);
/// assert_eq!(is_simple_power(5, 3), false);
/// ```
pub fn is_simple_power(x: i128, n: i128) -> bool {
    todo!()
}
