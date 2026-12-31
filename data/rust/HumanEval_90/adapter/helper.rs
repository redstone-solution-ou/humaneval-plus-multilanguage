fn check(c: usize, lst: &[i64], expected: Option<i64>) {
    let got = next_smallest(lst);
    assert_eq!(got, expected, "case {c}:");
}
