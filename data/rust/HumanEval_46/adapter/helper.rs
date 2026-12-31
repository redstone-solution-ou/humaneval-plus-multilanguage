fn check(c: usize, n: i64, expected: i128) {
    let got = fib4(n);
    assert_eq!(got, expected, "case {c}:");
}
