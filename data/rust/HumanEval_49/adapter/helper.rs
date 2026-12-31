fn check(c: usize, n: i64, p: i64, expected: i64) {
    let got = modp(n, p);
    assert_eq!(got, expected, "case {c}:");
}
