/// Returns the number of vowels in the word `s`.
///
/// Vowels in this case are 'a', 'e', 'i', 'o' and 'u', in lowercase or
/// uppercase. Here, 'y' is also a vowel, but only when it is at the end of
/// the given word.
///
/// # Examples
///
/// ```
/// assert_eq!(vowels_count("abcde"), 2);
/// assert_eq!(vowels_count("ACEDY"), 3);
/// ```
pub fn vowels_count(s: &str) -> i64 {
    let vowels = s.chars().filter(|&c| is_vowel(c)).count() as i64;
    let final_y = s.ends_with(['y', 'Y']);
    vowels + i64::from(final_y)
}

fn is_vowel(c: char) -> bool {
    matches!(c.to_ascii_lowercase(), 'a' | 'e' | 'i' | 'o' | 'u')
}
