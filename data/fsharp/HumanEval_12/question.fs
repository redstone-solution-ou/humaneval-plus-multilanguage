module Solution

/// Returns the longest string of a list of strings.
/// If several strings share the greatest length, returns the first of them.
/// Returns None if the list is empty.
///
/// The length of a string is its number of Unicode code points,
/// not its number of bytes or UTF-16 units (so it can differ from String.length).
///
/// Examples:
///   longest [] = None
///   longest [ "a"; "b"; "c" ] = Some "a"
///   longest [ "a"; "bb"; "ccc" ] = Some "ccc"
let longest (strings: string list) : string option =
    failwith "not implemented"
