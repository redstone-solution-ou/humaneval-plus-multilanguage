fn close(got: f64, expected: f64) -> bool {
    got == expected || (got - expected).abs() <= 1e-06 + 1e-7 * expected.abs()
}

fn check(c: usize, numbers: &[f64], expected: (f64, f64)) {
    let got = find_closest_elements(numbers);
    assert!(
        close(got.0, expected.0) && close(got.1, expected.1),
        "case {c}: got {got:?}, expected {expected:?}"
    );
}
