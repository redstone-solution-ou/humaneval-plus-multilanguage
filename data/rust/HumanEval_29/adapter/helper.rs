fn check(c: usize, strings: &[&str], prefix: &str, expected: &[&str]) {
    let got = filter_by_prefix(strings, prefix);
    if got.as_slice() != expected {
        panic!("case {c}: got {got:?}, expected {expected:?}");
    }
}
