fn check(c: usize, s: &str, expected: &str) {
    let got = anti_shuffle(s);
    assert_eq!(got.as_str(), expected, "case {c}:");
}
