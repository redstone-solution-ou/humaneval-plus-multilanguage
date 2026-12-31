fn check(c: usize, s: &str, n: i64, expected: i64) {
    let got = fruit_distribution(s, n);
    assert_eq!(got, expected, "case {c}: got {got}, expected {expected}");
}
