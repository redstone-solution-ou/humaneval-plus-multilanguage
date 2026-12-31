/// Returns the biggest even integer in the inclusive range `[x, y]`, where `x`
/// and `y` are positive. If there is no such number, returns `-1`.
///
/// # Examples
///
/// ```
/// assert_eq!(choose_num(12, 15), 14);
/// assert_eq!(choose_num(13, 12), -1);
/// ```
pub fn choose_num(x: i64, y: i64) -> i64 {
    let candidate = if y % 2 == 0 { y } else { y - 1 };
    if candidate >= x { candidate } else { -1 }
}
