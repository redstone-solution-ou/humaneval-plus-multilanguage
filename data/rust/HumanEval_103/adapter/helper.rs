fn check(c: usize, n: i64, m: i64, expected: Option<&str>) {
    let got = rounded_avg(n, m);
    assert_eq!(got.as_deref(), expected, "case {c}:");
}
