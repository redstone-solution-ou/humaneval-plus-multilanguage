fn check(c: usize, class_name: &str, extensions: &[&str], expected: &str) {
    let got = strongest_extension(class_name, extensions);
    assert_eq!(got, expected, "case {c}:");
}
