fn check(c: usize, s0: &str, s1: &str, expected: bool) {
    let got = same_chars(s0, s1);
    assert_eq!(got, expected, "case {c}: got {got}, expected {expected}");
}
