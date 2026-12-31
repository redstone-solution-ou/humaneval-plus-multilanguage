fn check(c: usize, text: &str, expected: &str) {
    let got = fix_spaces(text);
    assert_eq!(got.as_str(), expected, "case {c}:");
}
