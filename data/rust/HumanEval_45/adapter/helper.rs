fn close(got: f64, expected: f64) -> bool {
    if expected.is_nan() {
        got.is_nan()
    } else if expected.is_infinite() {
        got == expected
    } else {
        (got - expected).abs() <= 1e-06 + 1e-7 * expected.abs()
    }
}

fn check(c: usize, a: f64, h: f64, expected: f64) {
    let got = triangle_area(a, h);
    assert!(
        close(got, expected),
        "case {c}: got {got:?}, expected {expected:?}"
    );
}
