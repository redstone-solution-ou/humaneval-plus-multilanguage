fn close(got: f64, expected: f64) -> bool {
    got == expected || (got - expected).abs() <= 1e-06 + 1e-7 * expected.abs()
}

fn check(c: usize, xs: &[f64], expected: &[f64]) {
    let got = derivative(xs);
    let ok = got.len() == expected.len()
        && got.iter().zip(expected).all(|(&g, &e)| close(g, e));
    assert!(ok, "case {c}: got {got:?}, expected {expected:?}");
}
