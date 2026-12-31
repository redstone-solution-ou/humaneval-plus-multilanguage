fn check(c: usize, n: i64, x: i64, y: i64, expected: i64) {
    let got = x_or_y(n, x, y);
    assert_eq!(got, expected, "case {c}: got {got}, expected {expected}");
}
