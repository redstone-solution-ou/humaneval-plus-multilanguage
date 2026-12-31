fn check(c: usize, side_a: f64, side_b: f64, side_c: f64, expected: f64) {
    let got = triangle_area(side_a, side_b, side_c);
    let tolerance = 1e-6 + 1e-7 * expected.abs();
    assert!(
        (got - expected).abs() <= tolerance,
        "case {c}: got {got:?}, expected {expected:?}"
    );
}
