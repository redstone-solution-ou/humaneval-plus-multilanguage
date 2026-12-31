/// Returns an ordered version of the string `s`.
///
/// In the ordered version, every word (words are separated by the space
/// character `' '`) is replaced by a new word whose characters are arranged in
/// ascending order of their code point (the ASCII value for ASCII characters).
///
/// Note: the order of the words and all the blank spaces of the sentence are
/// kept.
///
/// # Examples
///
/// ```
/// assert_eq!(anti_shuffle("Hi"), "Hi");
/// assert_eq!(anti_shuffle("hello"), "ehllo");
/// assert_eq!(anti_shuffle("Hello World!!!"), "Hello !!!Wdlor");
/// ```
pub fn anti_shuffle(s: &str) -> String {
    s.split(' ')
        .map(sort_word)
        .collect::<Vec<String>>()
        .join(" ")
}

fn sort_word(word: &str) -> String {
    let mut chars: Vec<char> = word.chars().collect();
    chars.sort_unstable();
    chars.into_iter().collect()
}
