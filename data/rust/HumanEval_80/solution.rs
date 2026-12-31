/// Checks whether the string `s` is happy.
///
/// A string is happy if its length is at least 3 characters and every 3
/// consecutive characters are distinct.
///
/// # Examples
///
/// ```
/// assert_eq!(is_happy("a"), false);
/// assert_eq!(is_happy("aa"), false);
/// assert_eq!(is_happy("abcd"), true);
/// assert_eq!(is_happy("aabb"), false);
/// assert_eq!(is_happy("adb"), true);
/// assert_eq!(is_happy("xyy"), false);
/// ```
pub fn is_happy(s: &str) -> bool {
    let chars: Vec<char> = s.chars().collect();
    chars.len() >= 3
        && chars
            .windows(3)
            .all(|w| w[0] != w[1] && w[1] != w[2] && w[0] != w[2])
}
