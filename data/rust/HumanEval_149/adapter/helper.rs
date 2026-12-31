fn check(c: usize, lst: &[&str], expected: &[&str]) {
    let got: Vec<String> = sorted_list_sum(lst);
    assert_eq!(got, expected, "case {c}:");
}
