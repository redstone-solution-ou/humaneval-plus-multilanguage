fn check(c: usize, txt: &str, expected: bool) {
    let got = check_if_last_char_is_a_letter(txt);
    assert_eq!(got, expected, "case {c}:");
}
