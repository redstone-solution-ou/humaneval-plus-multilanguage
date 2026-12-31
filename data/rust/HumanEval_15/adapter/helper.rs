fn check(c: usize, n: i64, expected: &str) {
    let got = string_sequence(n);
    assert_eq!(got.as_str(), expected, "case {c}:");
}
