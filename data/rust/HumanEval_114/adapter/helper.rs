fn check(c: usize, nums: &[i64], expected: i64) {
    let got = min_sub_array_sum(nums);
    assert_eq!(got, expected, "case {c}:");
}
