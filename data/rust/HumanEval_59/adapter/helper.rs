fn check(c: usize, n: i64, expected: i64) {
    let got = largest_prime_factor(n);
    assert_eq!(got, expected, "case {c}:");
}
