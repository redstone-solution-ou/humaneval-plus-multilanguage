fn close(result: f64, expected: f64) -> bool {
    (result - expected).abs() <= 1e-06 + 1e-7 * expected.abs()
}

fn check(c: usize, numbers: &[f64], expected: &[f64]) {
    let got: Vec<f64> = get_positive(numbers);
    let ok = got.len() == expected.len()
        && got.iter().zip(expected.iter()).all(|(&g, &e)| close(g, e));
    if !ok {
        panic!("case {c}: got {got:?}, expected {expected:?}");
    }
}
