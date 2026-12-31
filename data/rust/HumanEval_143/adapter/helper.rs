fn check(c: usize, sentence: &str, expected: &str) {
    let got = words_in_sentence(sentence);
    assert_eq!(got, expected, "case {c}:");
}
