module Solution

/// Returns the word with the maximum number of unique characters.
/// The list is non-empty and contains different words. If several words have the
/// maximum number of unique characters, returns the one that comes first in
/// lexicographical (ordinal) order.
///
/// Examples:
///   findMax ["name"; "of"; "string"] = "string"
///   findMax ["name"; "enam"; "game"] = "enam"
///   findMax ["aaaaaaa"; "bb"; "cc"] = "aaaaaaa"
let findMax (words: string list) : string =
    words
    |> List.minBy (fun word -> -(word |> Seq.distinct |> Seq.length), word)
