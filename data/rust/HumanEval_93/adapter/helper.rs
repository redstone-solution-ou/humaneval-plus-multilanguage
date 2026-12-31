fn check(c: usize, message: &str, expected: &str) {
    let got = encode(message);
    assert_eq!(got.as_str(), expected, "case {c}:");
}
