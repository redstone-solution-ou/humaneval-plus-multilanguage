fn check(c: usize, string: &str, expected: &str) {
    let got = flip_case(string);
    assert_eq!(got.as_str(), expected, "case {c}:");
}
