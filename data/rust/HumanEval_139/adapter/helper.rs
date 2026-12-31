fn check(c: usize, n: i64, expected: i128) {
    let got = special_factorial(n);
    assert_eq!(got, expected, "case {c}:");
}
