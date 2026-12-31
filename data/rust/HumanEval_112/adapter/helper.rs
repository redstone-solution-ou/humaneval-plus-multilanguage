fn check(c: usize, s: &str, chars: &str, expected: (&str, bool)) {
    let got = reverse_delete(s, chars);
    assert_eq!((got.0.as_str(), got.1), expected, "case {c}:");
}
