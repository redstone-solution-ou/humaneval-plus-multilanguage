fn check(c: usize, value: &str, expected: i64) {
    let got = closest_integer(value);
    assert_eq!(got, expected, "case {c}:");
}
