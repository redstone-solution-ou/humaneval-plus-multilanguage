module Solution

/// Flips the case of each character of a string: lowercase characters become
/// uppercase, and uppercase characters become lowercase. All other characters
/// stay unchanged.
///
/// The string can hold non-ASCII text. A character is a Unicode code point, not
/// a byte or a UTF-16 unit (a .NET char). The conversion does not depend on the
/// current culture, and it uses the full Unicode case mappings:
///   - One character can become several characters: "ß" becomes "SS".
///   - Titlecase characters, such as "ǅ" (U+01C5), stay unchanged.
///   - "Σ" becomes "ς" at the end of a word, and "σ" elsewhere (the Final_Sigma
///     rule of Unicode, applied to the input string).
///
/// Examples:
///   flipCase "Hello" = "hELLO"
let flipCase (text: string) : string =
    failwith "not implemented"
