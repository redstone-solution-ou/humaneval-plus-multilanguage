fn check(c: usize, string: &str, expected: bool) {
    let got = prime_length(string);
    assert_eq!(got, expected, "case {c}:");
}
