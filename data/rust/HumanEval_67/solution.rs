/// Returns the number of mangoes in a basket of fruit.
///
/// The basket contains only apples, oranges and mangoes. The string `s` gives
/// the number of apples and the number of oranges, in the form
/// `"<a> apples and <b> oranges"`, and `n` is the total number of fruits in
/// the basket.
///
/// # Examples
///
/// ```
/// assert_eq!(fruit_distribution("5 apples and 6 oranges", 19), 8); // 19 - 5 - 6
/// assert_eq!(fruit_distribution("0 apples and 1 oranges", 3), 2); // 3 - 0 - 1
/// assert_eq!(fruit_distribution("2 apples and 3 oranges", 100), 95); // 100 - 2 - 3
/// assert_eq!(fruit_distribution("100 apples and 1 oranges", 120), 19); // 120 - 100 - 1
/// ```
pub fn fruit_distribution(s: &str, n: i64) -> i64 {
    let counted: i64 = s
        .split_whitespace()
        .filter_map(|word| word.parse::<i64>().ok())
        .sum();
    n - counted
}
