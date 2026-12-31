fn check(c: usize, number: i64, need: i64, remaining: i64, expected: (i64, i64)) {
    let got = eat(number, need, remaining);
    assert_eq!(got, expected, "case {c}:");
}
