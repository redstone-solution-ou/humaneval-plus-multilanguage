fn check(c: usize, lst: &[Vec<i64>], x: i64, expected: &[(i64, i64)]) {
    let got: Vec<(i64, i64)> = get_row(lst, x)
        .into_iter()
        .map(|(row, col)| (row as i64, col as i64))
        .collect();
    assert_eq!(got.as_slice(), expected, "case {c}:");
}
