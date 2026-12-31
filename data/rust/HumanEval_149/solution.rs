/// Removes the strings of odd length from `lst` and returns the remaining
/// strings in sorted order.
///
/// The result is sorted by ascending length, and strings of the same length
/// are sorted alphabetically (the default ordering of `str`). The length of a
/// string is its number of characters (`char`s). The input may contain
/// duplicates, and they are kept in the result.
///
/// # Examples
///
/// ```
/// assert_eq!(sorted_list_sum(&["aa", "a", "aaa"]), ["aa"]);
/// assert_eq!(sorted_list_sum(&["ab", "a", "aaa", "cd"]), ["ab", "cd"]);
/// ```
pub fn sorted_list_sum(lst: &[&str]) -> Vec<String> {
    let mut words: Vec<&str> = lst
        .iter()
        .copied()
        .filter(|word| word.chars().count() % 2 == 0)
        .collect();
    words.sort_by(|a, b| {
        a.chars()
            .count()
            .cmp(&b.chars().count())
            .then_with(|| a.cmp(b))
    });
    words.into_iter().map(str::to_string).collect()
}
