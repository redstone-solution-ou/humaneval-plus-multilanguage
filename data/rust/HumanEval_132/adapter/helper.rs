fn check(c: usize, brackets: &str, expected: bool) {
    let got = is_nested(brackets);
    assert_eq!(got, expected, "case {c}:");
}
