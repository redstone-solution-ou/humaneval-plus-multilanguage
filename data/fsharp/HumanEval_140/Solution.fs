module Solution

/// Given a string, replaces the spaces in it:
/// each run of more than 2 consecutive spaces becomes a single "-",
/// and every other space becomes an underscore "_".
///
/// Only the space character ' ' (U+0020) counts as a space. All other characters
/// are kept unchanged. The text may contain non-ASCII characters: a character is
/// a Unicode code point, not a byte or a UTF-16 code unit.
///
/// Examples:
///   fixSpaces "Example" = "Example"
///   fixSpaces "Example 1" = "Example_1"
///   fixSpaces " Example 2" = "_Example_2"
///   fixSpaces " Example   3" = "_Example-3"
let fixSpaces (text: string) : string =
    let dashed = System.Text.RegularExpressions.Regex.Replace(text, "[ ]{3,}", "-")
    dashed.Replace(' ', '_')
