fn check(c: usize, n: i64, expected: Vec<i64>) {
    let got = make_a_pile(n);
    assert_eq!(got, expected, "case {c}:");
}
