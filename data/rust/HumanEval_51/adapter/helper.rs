fn check(c: usize, text: &str, expected: &str) {
    let got = remove_vowels(text);
    assert_eq!(got.as_str(), expected, "case {c}:");
}
