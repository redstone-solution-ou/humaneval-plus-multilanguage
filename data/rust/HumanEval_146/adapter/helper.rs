fn check(c: usize, nums: &[i64], expected: usize) {
    let got = special_filter(nums);
    assert_eq!(got, expected, "case {c}:");
}
