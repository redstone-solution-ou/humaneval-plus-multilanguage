fn check(c: usize, n: i64, expected: i64) {
    let got = fib(n);
    assert_eq!(got, expected, "case {c}:");
}
