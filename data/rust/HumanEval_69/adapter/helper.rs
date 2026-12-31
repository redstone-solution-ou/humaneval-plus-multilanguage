fn check(c: usize, lst: &[i64], expected: i64) {
    let got = search(lst);
    assert_eq!(got, expected, "case {c}:");
}
