fn check(c: usize, n: i64, expected: &str) {
    let got = solve(n);
    assert_eq!(got, expected, "case {c}:");
}
