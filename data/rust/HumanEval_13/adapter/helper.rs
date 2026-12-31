fn check(c: usize, a: i64, b: i64, expected: i64) {
    let got = greatest_common_divisor(a, b);
    assert_eq!(got, expected, "case {c}: got {got}, expected {expected}");
}
