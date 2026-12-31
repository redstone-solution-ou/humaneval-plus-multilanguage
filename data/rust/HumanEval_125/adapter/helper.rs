fn check(c: usize, txt: &str, expected: SplitResult) {
    let got = split_words(txt);
    assert_eq!(got, expected, "case {c}:");
}
