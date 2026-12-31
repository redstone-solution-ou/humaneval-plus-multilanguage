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
/// `find_zero` returns an `x` such that `poly(xs, x) = 0`, up to an absolute
/// error of `1e-4` in the value of `poly(xs, x)`.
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
    // Widen the interval until the polynomial changes sign on it.
    let (mut begin, mut end) = (-1.0_f64, 1.0_f64);
    let mut f_begin = poly(xs, begin);
    let mut f_end = poly(xs, end);
    while f_begin * f_end > 0.0 {
        begin *= 2.0;
        end *= 2.0;
        f_begin = poly(xs, begin);
        f_end = poly(xs, end);
    }

    // Keep the point with the smallest absolute value of the polynomial.
    let (mut best, mut best_error) = if f_begin.abs() <= f_end.abs() {
        (begin, f_begin.abs())
    } else {
        (end, f_end.abs())
    };

    // Bisect until the zero is exact or no double is left between the bounds.
    while best_error != 0.0 {
        let center = (begin + end) / 2.0;
        if center <= begin || center >= end {
            break;
        }
        let f_center = poly(xs, center);
        if f_center.abs() < best_error {
            best = center;
            best_error = f_center.abs();
        }
        if f_center * f_begin > 0.0 {
            begin = center;
            f_begin = f_center;
        } else {
            end = center;
        }
    }
    best
}
