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
    // Newton's method from 0: it finds a zero where the polynomial evaluates
    // accurately, when there is one near the origin.
    let dxs: Vec<f64> = xs
        .iter()
        .enumerate()
        .skip(1)
        .map(|(i, &coeff)| coeff * i as f64)
        .collect();
    let mut x = 0.0_f64;
    let (mut newton_best, mut newton_error) = (0.0_f64, f64::INFINITY);
    for _ in 0..1000 {
        let fx = poly(xs, x);
        if !fx.is_finite() {
            break;
        }
        if fx.abs() < newton_error {
            newton_best = x;
            newton_error = fx.abs();
        }
        if fx.abs() < 1e-5 {
            return x;
        }
        let dfx = poly(&dxs, x);
        let next = x - fx / dfx;
        if !next.is_finite() {
            break;
        }
        x = next;
    }
    if newton_error <= 1e-4 {
        return newton_best;
    }

    let bisected = bisect_zero(xs);
    let bisected_error = poly(xs, bisected).abs();
    if bisected_error.is_finite() && bisected_error < newton_error {
        bisected
    } else {
        newton_best
    }
}

/// Finds a zero by bisection on an interval where the polynomial changes sign.
fn bisect_zero(xs: &[f64]) -> f64 {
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
