module Solution

/// Returns whichever of the two lists of strings has the smaller total number
/// of characters, summed over all the strings of the list.
///
/// If the two lists have the same total number of characters, returns the first list.
///
/// A character is a Unicode code point, not a byte or a UTF-16 code unit
/// (a .NET char): a character above U+FFFF counts as one character.
///
/// Examples:
///
///     totalMatch [] [] = []
///     totalMatch ["hi"; "admin"] ["hI"; "Hi"] = ["hI"; "Hi"]
///     totalMatch ["hi"; "admin"] ["hi"; "hi"; "admin"; "project"] = ["hi"; "admin"]
///     totalMatch ["hi"; "admin"] ["hI"; "hi"; "hi"] = ["hI"; "hi"; "hi"]
///     totalMatch ["4"] ["1"; "2"; "3"; "4"; "5"] = ["4"]
let totalMatch (lst1: string list) (lst2: string list) : string list =
    failwith "not implemented"
