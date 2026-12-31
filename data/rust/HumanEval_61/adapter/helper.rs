fn check(c: usize, brackets: &str, expected: bool) {
    let got = correct_bracketing(brackets);
    assert_eq!(got, expected, "case {c}:");
}
