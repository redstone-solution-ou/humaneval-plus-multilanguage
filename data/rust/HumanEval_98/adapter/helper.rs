fn check(c: usize, s: &str, expected: i64) {
    let got = count_upper(s);
    assert_eq!(got, expected, "case {c}:");
}
