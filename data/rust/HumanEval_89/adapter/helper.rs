fn check(c: usize, s: &str, expected: &str) {
    let got = encrypt(s);
    assert_eq!(got, expected, "case {c}:");
}
