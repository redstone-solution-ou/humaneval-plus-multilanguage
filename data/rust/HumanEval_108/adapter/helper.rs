fn check(c: usize, arr: &[i64], expected: i64) {
    let got = count_nums(arr) as i64;
    assert!(got == expected, "case {c}: got {got}, expected {expected}");
}
