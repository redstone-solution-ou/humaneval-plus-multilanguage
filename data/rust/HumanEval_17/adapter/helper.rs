fn check(c: usize, music_string: &str, expected: &[i64]) {
    let got: Vec<i64> = parse_music(music_string);
    assert_eq!(got.as_slice(), expected, "case {c}:");
}
