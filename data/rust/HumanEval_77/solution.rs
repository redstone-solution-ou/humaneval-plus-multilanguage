/// Returns `true` if the integer `a` is the cube of some integer, and `false`
/// otherwise.
///
/// Negative integers can be cubes too: `-1` is the cube of `-1`.
///
/// You may assume that the input is always valid. Any `i128` value is a valid
/// input.
///
/// # Examples
///
/// ```
/// assert_eq!(is_cube(1), true);
/// assert_eq!(is_cube(2), false);
/// assert_eq!(is_cube(-1), true);
/// assert_eq!(is_cube(64), true);
/// assert_eq!(is_cube(0), true);
/// assert_eq!(is_cube(180), false);
/// ```
pub fn is_cube(a: i128) -> bool {
    // `a` is a cube exactly when its absolute value is one.
    let n = a.unsigned_abs();
    let root = floor_cbrt(n);
    root * root * root == n
}

/// Returns the largest integer whose cube is at most `n`.
fn floor_cbrt(n: u128) -> u128 {
    // The cube root of a `u128` is below 2^43, so it has at most 43 bits.
    // Set them from the highest to the lowest while the cube still fits.
    let mut root: u128 = 0;
    for bit in (0..43).rev() {
        let candidate = root | (1 << bit);
        if candidate.checked_pow(3).is_some_and(|cube| cube <= n) {
            root = candidate;
        }
    }
    root
}
