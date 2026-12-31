/// Given the lengths of the three sides of a triangle, returns the area of
/// the triangle rounded to 2 decimal places if the three sides form a valid
/// triangle. Otherwise returns `-1.0`.
///
/// Three sides make a valid triangle when the sum of any two sides is greater
/// than the third side.
///
/// # Examples
///
/// ```
/// assert_eq!(triangle_area(3.0, 4.0, 5.0), 6.00);
/// assert_eq!(triangle_area(1.0, 2.0, 10.0), -1.0);
/// ```
pub fn triangle_area(a: f64, b: f64, c: f64) -> f64 {
    if a + b <= c || a + c <= b || b + c <= a {
        return -1.0;
    }
    // Heron's formula.
    let s = (a + b + c) / 2.0;
    let area = (s * (s - a) * (s - b) * (s - c)).sqrt();
    round_to_cents(area)
}

/// Rounds to 2 decimal places from the exact decimal value of `x`, which
/// avoids the error that `(x * 100.0).round() / 100.0` can introduce.
fn round_to_cents(x: f64) -> f64 {
    format!("{x:.2}")
        .parse()
        .expect("a formatted f64 is a valid f64")
}
