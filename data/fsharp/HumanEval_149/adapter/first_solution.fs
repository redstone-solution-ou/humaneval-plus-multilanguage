module Solution

/// Removes the strings of odd length from the list `words`, and returns the
/// remaining strings in sorted order.
///
/// The result is in ascending order of string length. Strings of the same
/// length are in alphabetical order (ordinal comparison of the characters).
/// The list may contain duplicates, and the result keeps them.
///
/// Examples:
///
///     sortedListSum ["aa"; "a"; "aaa"] = ["aa"]
///     sortedListSum ["ab"; "a"; "aaa"; "cd"] = ["ab"; "cd"]
let sortedListSum (words: string list) : string list =
    words
    |> List.filter (fun word -> word.Length % 2 = 0)
    |> List.sortBy (fun word -> word.Length, word)
