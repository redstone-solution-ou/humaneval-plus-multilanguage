fn check(c: usize, n: i64, expected: &[f64]) {
    let got = tri(n);
    let ok = got.len() == expected.len()
        && got
            .iter()
            .zip(expected)
            .all(|(g, e)| (g - e).abs() <= 1e-06 + 1e-7 * e.abs());
    assert!(ok, "case {c}: got {got:?}, expected {expected:?}");
}
