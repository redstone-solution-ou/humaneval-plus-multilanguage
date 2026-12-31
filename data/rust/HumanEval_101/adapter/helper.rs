fn check(c: usize, s: &str, expected: &[&str]) {
    let got = words_string(s);
    assert_eq!(got.as_slice(), expected, "case {c}:");
}
