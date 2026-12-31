fn check(c: usize, x: i128, y: i128, expected: i128) {
    let got = add(x, y);
    assert_eq!(got, expected, "case {c}: got {got}, expected {expected}");
}
