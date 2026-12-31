fn check(c: usize, lst: &[i64], expected: (Option<i64>, Option<i64>)) {
    let got = largest_smallest_integers(lst);
    assert_eq!(got, expected, "case {c}:");
}
