fn check(c: usize, n: i64, expected: i64) {
    let got = sum_to_n(n);
    assert_eq!(got, expected, "case {c}:");
}
