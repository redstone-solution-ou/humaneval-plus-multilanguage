fn check(c: usize, interval1: (i64, i64), interval2: (i64, i64), expected: &str) {
    let got = intersection(interval1, interval2);
    assert_eq!(got, expected, "case {c}:");
}
