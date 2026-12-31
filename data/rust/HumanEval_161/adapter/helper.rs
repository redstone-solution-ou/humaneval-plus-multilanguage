fn check(c: usize, s: &str, expected: &str) {
    let got = solve(s);
    assert_eq!(got.as_str(), expected, "case {c}:");
}
