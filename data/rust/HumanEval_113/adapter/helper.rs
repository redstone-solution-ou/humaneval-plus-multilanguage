fn check(c: usize, lst: &[&str], expected: &[&str]) {
    let got: Vec<String> = odd_count(lst);
    assert_eq!(got, expected, "case {c}:");
}
