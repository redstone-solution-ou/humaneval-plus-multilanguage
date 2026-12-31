fn check(c: usize, x: i64, y: i64, expected: i64) {
    let got = choose_num(x, y);
    assert_eq!(got, expected, "case {c}: got {got}, expected {expected}");
}
