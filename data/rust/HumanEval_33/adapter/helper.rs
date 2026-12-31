fn check(c: usize, values: &[i64], expected: &[i64]) {
    let got = sort_third(values);
    assert_eq!(got.as_slice(), expected, "case {c}:");
}
