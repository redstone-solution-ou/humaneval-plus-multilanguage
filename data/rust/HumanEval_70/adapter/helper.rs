fn check(c: usize, lst: &[i64], expected: &[i64]) {
    let got = strange_sort_list(lst);
    assert_eq!(got.as_slice(), expected, "case {c}:");
}
