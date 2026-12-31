fn check(c: usize, l: &[i64], expected: bool) {
    let got = monotonic(l);
    assert_eq!(got, expected, "case {c}:");
}
