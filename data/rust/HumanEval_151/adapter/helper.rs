fn check(c: usize, lst: &[Number], expected: i64) {
    let got = double_the_difference(lst);
    assert_eq!(got, expected, "case {c}:");
}
