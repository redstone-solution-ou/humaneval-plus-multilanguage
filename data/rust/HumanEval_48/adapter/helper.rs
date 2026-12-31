fn check(c: usize, text: &str, expected: bool) {
    let got = is_palindrome(text);
    assert_eq!(got, expected, "case {c}:");
}
