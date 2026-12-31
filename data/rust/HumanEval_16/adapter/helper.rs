fn check(c: usize, string: &str, expected: i64) {
    let got = count_distinct_characters(string);
    assert_eq!(got, expected, "case {c}:");
}
