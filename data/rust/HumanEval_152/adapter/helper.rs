fn check(c: usize, game: &[i64], guess: &[i64], expected: &[i64]) {
    let got = compare(game, guess);
    assert_eq!(got.as_slice(), expected, "case {c}:");
}
