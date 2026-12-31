fn check(c: usize, paren_string: &str, expected: &[&str]) {
    let got = separate_paren_groups(paren_string);
    assert_eq!(got, expected, "case {c}:");
}
