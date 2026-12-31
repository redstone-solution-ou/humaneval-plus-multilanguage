fn check(c: usize, num: i64, expected: (i64, i64)) {
    let got = even_odd_count(num);
    assert_eq!(got, expected, "case {c}:");
}
