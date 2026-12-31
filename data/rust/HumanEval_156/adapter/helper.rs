fn check(c: usize, number: i64, expected: &str) {
    let got = int_to_mini_roman(number);
    assert_eq!(got, expected, "case {c}: int_to_mini_roman({number})");
}
