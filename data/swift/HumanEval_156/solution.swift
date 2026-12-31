/// Returns the Roman numeral equivalent of a positive integer, in lowercase.
///
/// Restrictions: `1 <= number <= 1000`
///
/// Examples:
/// ```
/// intToMiniRoman(19) == "xix"
/// intToMiniRoman(152) == "clii"
/// intToMiniRoman(426) == "cdxxvi"
/// ```
func intToMiniRoman(_ number: Int) -> String {
    let numerals: [(value: Int, symbol: String)] = [
        (1000, "m"), (900, "cm"), (500, "d"), (400, "cd"),
        (100, "c"), (90, "xc"), (50, "l"), (40, "xl"),
        (10, "x"), (9, "ix"), (5, "v"), (4, "iv"), (1, "i"),
    ]
    var remaining = number
    var result = ""
    for (value, symbol) in numerals {
        while remaining >= value {
            result += symbol
            remaining -= value
        }
    }
    return result
}
