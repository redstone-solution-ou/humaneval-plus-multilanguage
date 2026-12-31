fn check(c: usize, s: &str, expected: i64) {
    let got = digit_sum(s);
    assert_eq!(got, expected, "case {c}:");
}
