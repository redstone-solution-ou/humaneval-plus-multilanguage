fn check(c: usize, s: &str, expected: i64) {
    let got = is_bored(s);
    assert_eq!(got, expected, "case {c}:");
}
