/// Returns the derivative of a polynomial, in the same form as the input.
///
/// `xs` holds the coefficients of the polynomial
/// `xs[0] + xs[1] * x + xs[2] * x^2 + ...`.
///
/// # Examples
///
/// ```
/// assert_eq!(derivative(&[3.0, 1.0, 2.0, 4.0, 5.0]), vec![1.0, 4.0, 12.0, 20.0]);
/// assert_eq!(derivative(&[1.0, 2.0, 3.0]), vec![2.0, 6.0]);
/// ```
pub fn derivative(xs: &[f64]) -> Vec<f64> {
    xs.iter()
        .enumerate()
        .skip(1)
        .map(|(i, &x)| i as f64 * x)
        .collect()
}
