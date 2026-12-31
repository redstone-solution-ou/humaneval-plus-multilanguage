fn check(c: usize, l: &[f64], expected: f64) {
    let got = median(l);
    assert!(
        (got - expected).abs() <= 1e-06 + 1e-7 * expected.abs(),
        "case {c}: got {got:?}, expected {expected:?}"
    );
}
