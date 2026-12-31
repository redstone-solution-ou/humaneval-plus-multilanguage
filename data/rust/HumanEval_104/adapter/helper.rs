fn check(c: usize, x: &[i64], expected: &[i64]) {
    let got = unique_digits(x);
    assert_eq!(got.as_slice(), expected, "case {c}:");
}
