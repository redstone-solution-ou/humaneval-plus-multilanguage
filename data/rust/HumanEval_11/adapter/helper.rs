fn check(c: usize, a: &str, b: &str, expected: &str) {
    let got = string_xor(a, b);
    assert_eq!(got, expected, "case {c}:");
}
