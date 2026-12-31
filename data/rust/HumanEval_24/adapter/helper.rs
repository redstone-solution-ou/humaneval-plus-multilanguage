fn check(c: usize, n: i64, expected: i64) {
    let got = largest_divisor(n);
    assert_eq!(got, expected, "case {c}:");
}
