/// Evaluates the polynomial with coefficients `xs` at the point `x`.
///
/// Returns `xs[0] + xs[1] * x + xs[2] * x^2 + ... + xs[n] * x^n`.
pub fn poly(xs: &[f64], x: f64) -> f64 {
    xs.iter()
        .enumerate()
        .map(|(i, &coeff)| coeff * x.powf(i as f64))
        .sum()
}

/// Finds a zero of a polynomial.
///
/// `xs` are the coefficients of the polynomial, starting with the constant term.
/// `find_zero` returns an `x` such that `poly(xs, x) = 0`.
///
/// It returns only one zero, even if there are many. Moreover, `xs` always has
/// an even number of coefficients and its last coefficient (the one of the
/// highest power) is non-zero, as this guarantees a solution.
///
/// # Examples
///
/// ```
/// // f(x) = 1 + 2x
/// let x = find_zero(&[1.0, 2.0]);
/// assert_eq!((x * 100.0).round() / 100.0, -0.5);
///
/// // (x - 1) * (x - 2) * (x - 3) = -6 + 11x - 6x^2 + x^3
/// let x = find_zero(&[-6.0, 11.0, -6.0, 1.0]);
/// assert_eq!((x * 100.0).round() / 100.0, 1.0);
/// ```
pub fn find_zero(xs: &[f64]) -> f64 {
    todo!()
}
