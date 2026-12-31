fn check(c: usize, string: &str, expected: &[&str]) {
    let got = all_prefixes(string);
    if got.as_slice() != expected {
        panic!("case {c}: got {got:?}, expected {expected:?}");
    }
}
