/// Given the lengths of the three sides of a triangle, returns `true` if the
/// three sides form a right-angled triangle, `false` otherwise.
///
/// A right-angled triangle is a triangle in which one angle is a right angle,
/// i.e. 90 degrees. The sides may be given in any order, and the lengths are
/// compared exactly, without a tolerance.
///
/// # Examples
///
/// ```
/// assert_eq!(right_angle_triangle(3.0, 4.0, 5.0), true);
/// assert_eq!(right_angle_triangle(1.0, 2.0, 3.0), false);
/// ```
pub fn right_angle_triangle(a: f64, b: f64, c: f64) -> bool {
    let (a2, b2, c2) = (a * a, b * b, c * c);
    a2 == b2 + c2 || b2 == a2 + c2 || c2 == a2 + b2
}
