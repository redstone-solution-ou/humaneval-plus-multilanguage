fn check(c: usize, lst: &[i64], expected: bool) {
    let got = is_sorted(lst);
    assert_eq!(got, expected, "case {c}:");
}
