fn check(c: usize, x: &str, n: &str, expected: bool) {
    let got = simplify(x, n);
    assert_eq!(got, expected, "case {c}:");
}
