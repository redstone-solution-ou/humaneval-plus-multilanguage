fn sum_terms(xs: &[f64], x: f64) -> f64 {
    let mut total = 0.0_f64;
    for (i, &coeff) in xs.iter().enumerate() {
        total += coeff * x.powf(i as f64);
    }
    total
}

fn check(c: usize, xs: &[f64], expected: f64) {
    let got = find_zero(xs);
    let value = sum_terms(xs, got);
    if value.abs() <= 1e-4 {
        return;
    }
    // A zero within d of the result: the sign changes (or a value is 0) around it.
    let d = 1e-6 * got.abs().max(1.0);
    let below = sum_terms(xs, got - d);
    let above = sum_terms(xs, got + d);
    let bracketed = below == 0.0
        || above == 0.0
        || (below < 0.0 && above > 0.0)
        || (below > 0.0 && above < 0.0);
    assert!(
        bracketed,
        "case {c}: got {got:?} where the sum of the terms is {value:?}, expected a zero such as {expected:?}"
    );
}
