fn check(c: usize, string: &str, expected: &str) {
    let got = make_palindrome(string);
    assert_eq!(got, expected, "case {c}:");
}
