fn check(c: usize, s: &str, expected: bool) {
    let got = is_happy(s);
    assert_eq!(got, expected, "case {c}:");
}
