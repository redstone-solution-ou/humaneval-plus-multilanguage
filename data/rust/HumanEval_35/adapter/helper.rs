fn check(c: usize, numbers: &[f64], expected: f64) {
    let got = max_element(numbers);
    let tolerance = 1e-6 + 1e-7 * expected.abs();
    assert!(
        (got - expected).abs() <= tolerance,
        "case {c}: got {got:?}, expected {expected:?}"
    );
}
