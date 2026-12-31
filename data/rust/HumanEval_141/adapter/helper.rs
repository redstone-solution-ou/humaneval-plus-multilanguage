fn check(c: usize, file_name: &str, expected: &str) {
    let got = file_name_check(file_name);
    if got != expected {
        panic!("case {c}: got {got:?}, expected {expected:?}");
    }
}
