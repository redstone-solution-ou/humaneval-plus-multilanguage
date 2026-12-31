/// Simplifies the expression `x * n` and reports whether it is a whole number.
///
/// Returns `true` if `x * n` evaluates to a whole number and `false` otherwise.
/// Both `x` and `n` are string representations of a fraction, in the format
/// `<numerator>/<denominator>`, where both the numerator and the denominator
/// are positive whole numbers.
///
/// You can assume that `x` and `n` are valid fractions, and that they do not
/// have zero as the denominator.
///
/// # Examples
///
/// ```
/// assert_eq!(simplify("1/5", "5/1"), true);
/// assert_eq!(simplify("1/6", "2/1"), false);
/// assert_eq!(simplify("7/10", "10/2"), false);
/// ```
pub fn simplify(x: &str, n: &str) -> bool {
    let (x_num, x_den) = parse_fraction(x);
    let (n_num, n_den) = parse_fraction(n);
    (x_num * n_num) % (x_den * n_den) == 0
}

/// Parses `<numerator>/<denominator>`. The parts are `i128` so that the
/// products of two 64-bit values do not overflow.
fn parse_fraction(s: &str) -> (i128, i128) {
    let (num, den) = s.split_once('/').expect("a fraction contains '/'");
    (
        num.parse().expect("the numerator is an integer"),
        den.parse().expect("the denominator is an integer"),
    )
}
