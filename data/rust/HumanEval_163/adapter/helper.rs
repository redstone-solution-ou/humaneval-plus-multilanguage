fn check(c: usize, a: i64, b: i64, expected: Vec<i64>) {
    let got = generate_integers(a, b);
    assert_eq!(got, expected, "case {c}:");
}
