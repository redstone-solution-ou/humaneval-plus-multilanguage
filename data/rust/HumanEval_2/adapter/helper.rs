fn close(got: f64, expected: f64) -> bool {
    got == expected || (got - expected).abs() <= 1e-06 + 1e-7 * expected.abs()
}

fn check(c: usize, number: f64, expected: f64) {
    let got = truncate_number(number);
    assert!(
        close(got, expected),
        "case {c}: got {got:?}, expected {expected:?}"
    );
}
