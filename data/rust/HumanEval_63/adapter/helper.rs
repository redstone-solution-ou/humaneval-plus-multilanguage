fn check(c: usize, n: i64, expected: i128) {
    let got = fibfib(n);
    assert_eq!(got, expected, "case {c}:");
}
