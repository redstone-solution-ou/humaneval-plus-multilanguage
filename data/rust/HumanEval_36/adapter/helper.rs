fn check(c: usize, n: i64, expected: i64) {
    let got = fizz_buzz(n);
    assert_eq!(got, expected, "case {c}: got {got}, expected {expected}");
}
