fn check(c: usize, values: &[Value], expected: &[i64]) {
    let got = filter_integers(values);
    assert_eq!(got.as_slice(), expected, "case {c}:");
}
