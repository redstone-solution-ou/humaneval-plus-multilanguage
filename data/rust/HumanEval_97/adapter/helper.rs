fn check(c: usize, a: i64, b: i64, expected: i64) {
    let got = multiply(a, b);
    assert_eq!(got, expected, "case {c}:");
}
