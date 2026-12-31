fn check(c: usize, lst1: &[i64], lst2: &[i64], expected: &str) {
    let got = exchange(lst1, lst2);
    assert_eq!(got, expected, "case {c}:");
}
