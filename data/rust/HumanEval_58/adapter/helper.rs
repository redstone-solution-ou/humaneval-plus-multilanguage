fn check(c: usize, l1: &[i64], l2: &[i64], expected: &[i64]) {
    let got = common(l1, l2);
    assert_eq!(got.as_slice(), expected, "case {c}:");
}
