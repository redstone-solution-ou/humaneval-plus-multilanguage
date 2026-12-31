fn check(c: usize, s: &str, n: i64, expected: &[&str]) {
    let got = select_words(s, n);
    if got != expected {
        panic!("case {c}: got {got:?}, expected {expected:?}");
    }
}
