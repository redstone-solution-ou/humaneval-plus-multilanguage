fn check(c: usize, num: &str, expected: i64) {
    let got = hex_key(num);
    assert_eq!(got, expected, "case {c}:");
}
