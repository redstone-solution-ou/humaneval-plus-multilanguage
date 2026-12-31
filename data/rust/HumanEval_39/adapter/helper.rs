fn check(c: usize, n: i64, expected: i64) {
    let got = prime_fib(n);
    assert_eq!(got, expected, "case {c}:");
}
