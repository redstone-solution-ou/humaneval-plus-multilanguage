fn check(c: usize, words: &[&str], expected: &str) {
    let got = find_max(words);
    if got != expected {
        panic!("case {c}: got {got:?}, expected {expected:?}");
    }
}
