module Solution

/// Returns the list of all non-empty prefixes of the input string,
/// from the shortest to the longest.
///
/// A character is a Unicode code point, not a byte or a UTF-16 code unit:
/// a prefix never splits a surrogate pair.
/// The empty string has no prefixes, so its result is the empty list.
///
/// Example:
///     allPrefixes "abc" = [ "a"; "ab"; "abc" ]
let allPrefixes (text: string) : string list =
    failwith "not implemented"
