module Solution

/// Concatenates a list of strings into a single string.
///
/// The strings may contain non-ASCII text. A character is a Unicode code point,
/// not a byte or a UTF-16 code unit, and every character must be preserved.
///
/// Examples:
///
///     concatenate [] = ""
///     concatenate ["a"; "b"; "c"] = "abc"
let concatenate (strings: string list) : string =
    failwith "not implemented"
