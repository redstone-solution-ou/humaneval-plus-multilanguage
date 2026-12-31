fn check(c: usize, grid: &[Vec<i64>], capacity: i64, expected: i64) {
    let got = max_fill(grid, capacity);
    assert_eq!(got, expected, "case {c}:");
}
