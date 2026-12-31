fn check(c: usize, string: &str, substring: &str, expected: i64) {
    let got = how_many_times(string, substring);
    assert_eq!(got, expected, "case {c}:");
}
