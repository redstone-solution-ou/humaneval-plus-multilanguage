fn check(c: usize, strings: &[&str], substring: &str, expected: &[&str]) {
    let got = filter_by_substring(strings, substring);
    assert_eq!(got.as_slice(), expected, "case {c}:");
}
