fn check(c: usize, numbers: &[f64], expected: f64) {
    let got = mean_absolute_deviation(numbers);
    let close = got == expected
        || (got.is_nan() && expected.is_nan())
        || (got.is_finite()
            && expected.is_finite()
            && (got - expected).abs() <= 1e-6 + 1e-7 * expected.abs());
    assert!(close, "case {c}: got {got:?}, expected {expected:?}");
}
