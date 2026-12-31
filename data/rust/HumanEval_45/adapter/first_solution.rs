/// Returns the area of a triangle, given the length `a` of a side and the
/// height `h` relative to that side.
///
/// # Examples
///
/// ```
/// assert_eq!(triangle_area(5.0, 3.0), 7.5);
/// ```
pub fn triangle_area(a: f64, h: f64) -> f64 {
    a * h / 2.0
}
