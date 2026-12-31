fn check(c: usize, grid: &[Vec<i64>], k: i64, expected: &[i64]) {
    let k = usize::try_from(k).expect("k must fit in usize");
    let got: Vec<i64> = min_path(grid, k);
    if got.as_slice() != expected {
        panic!("case {c}: got {got:?}, expected {expected:?}");
    }
}
