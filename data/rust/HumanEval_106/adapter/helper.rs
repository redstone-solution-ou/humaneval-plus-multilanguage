fn check(c: usize, n: i64, expected: Vec<i128>) {
    let got = f(n);
    assert_eq!(got, expected, "case {c}:");
}
