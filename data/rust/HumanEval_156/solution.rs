/// Given a positive integer, returns its Roman numeral equivalent as a
/// lowercase string.
///
/// Restrictions: `1 <= number <= 1000`
///
/// # Examples
///
/// ```
/// assert_eq!(int_to_mini_roman(19), "xix");
/// assert_eq!(int_to_mini_roman(152), "clii");
/// assert_eq!(int_to_mini_roman(426), "cdxxvi");
/// ```
pub fn int_to_mini_roman(number: i64) -> String {
    const NUMERALS: [(i64, &str); 13] = [
        (1000, "m"),
        (900, "cm"),
        (500, "d"),
        (400, "cd"),
        (100, "c"),
        (90, "xc"),
        (50, "l"),
        (40, "xl"),
        (10, "x"),
        (9, "ix"),
        (5, "v"),
        (4, "iv"),
        (1, "i"),
    ];

    let mut remaining = number;
    let mut roman = String::new();
    for (value, symbol) in NUMERALS {
        while remaining >= value {
            roman.push_str(symbol);
            remaining -= value;
        }
    }
    roman
}
