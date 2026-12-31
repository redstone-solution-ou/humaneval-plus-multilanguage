fn check(c: usize, string: &str, expected: i64) {
    let got = strlen(string);
    assert_eq!(got, expected, "case {c}:");
}
