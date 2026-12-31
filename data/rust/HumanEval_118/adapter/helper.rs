fn check(c: usize, word: &str, expected: &str) {
    let got = get_closest_vowel(word);
    assert_eq!(got, expected, "case {c}:");
}
