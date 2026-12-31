fn check(c: usize, n: i64, expected: i128) {
    let got = starts_one_ends(n);
    assert_eq!(got, expected, "case {c}: got {got}, expected {expected}");
}
