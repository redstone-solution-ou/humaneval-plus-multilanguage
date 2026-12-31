fn check(c: usize, paren_string: &str, expected: Vec<i64>) {
    let got = parse_nested_parens(paren_string);
    assert_eq!(got, expected, "case {c}:");
}
