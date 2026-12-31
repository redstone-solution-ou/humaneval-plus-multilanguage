fn check(c: usize, x: i64, shift: i64, expected: &str) {
    let got = circular_shift(x, shift);
    assert_eq!(got, expected, "case {c}:");
}
