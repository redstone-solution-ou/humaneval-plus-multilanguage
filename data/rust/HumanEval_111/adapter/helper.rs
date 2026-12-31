use std::collections::BTreeMap;

fn check(c: usize, test: &str, expected: &[(&str, i64)]) {
    let got: BTreeMap<String, i64> = histogram(test)
        .into_iter()
        .map(|(letter, count)| (letter.to_string(), count))
        .collect();
    let expected: BTreeMap<String, i64> = expected
        .iter()
        .map(|&(letter, count)| (letter.to_string(), count))
        .collect();
    assert_eq!(got, expected, "case {c}:");
}
