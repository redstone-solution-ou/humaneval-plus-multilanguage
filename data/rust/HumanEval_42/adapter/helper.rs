fn check(c: usize, l: &[i64], expected: &[i64]) {
    let got = incr_list(l);
    assert_eq!(got.as_slice(), expected, "case {c}:");
}
