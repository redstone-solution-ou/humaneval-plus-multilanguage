fn check(c: usize, lst: &[&str], expected: &str) {
    let got = match_parens(lst);
    assert_eq!(got, expected, "case {c}:");
}
