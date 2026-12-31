fn check(c: usize, x: i64, base: i64, expected: &str) {
    let got = change_base(x, base);
    assert_eq!(got, expected, "case {c}:");
}
