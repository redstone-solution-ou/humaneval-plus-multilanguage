fn check(c: usize, date: &str, expected: bool) {
    let got = valid_date(date);
    assert_eq!(got, expected, "case {c}: got {got:?}, expected {expected:?}");
}
