fn check(c: usize, l: &[i64], expected: &[i64]) {
    let got = unique(l);
    assert_eq!(got, expected, "case {c}:");
}
