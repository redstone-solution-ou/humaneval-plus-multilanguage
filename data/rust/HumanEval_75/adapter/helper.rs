fn check(c: usize, a: i64, expected: bool) {
    let got = is_multiply_prime(a);
    assert_eq!(got, expected, "case {c}: is_multiply_prime({a})");
}
