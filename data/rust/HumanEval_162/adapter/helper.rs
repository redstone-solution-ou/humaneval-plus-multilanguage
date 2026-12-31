fn check(c: usize, text: &str, expected: Option<&str>) {
    let got = string_to_md5(text);
    assert_eq!(got.as_deref(), expected, "case {c}:");
}
