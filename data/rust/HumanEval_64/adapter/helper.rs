fn check(c: usize, s: &str, expected: i64) {
    let got = vowels_count(s);
    assert_eq!(got, expected, "case {c}:");
}
