fn check(c: usize, n: i64, expected: bool) {
    let got = is_prime(n);
    assert_eq!(got, expected, "case {c}: is_prime({n})");
}
