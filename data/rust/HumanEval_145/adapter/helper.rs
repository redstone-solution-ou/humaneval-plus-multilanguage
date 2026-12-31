fn check(c: usize, nums: &[i64], expected: &[i64]) {
    let got = order_by_points(nums);
    assert_eq!(got.as_slice(), expected, "case {c}:");
}
