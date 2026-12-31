module Solution

open System

/// <summary>
/// Filters a list of strings, keeping only the ones that start with the given prefix.
/// The kept strings stay in their original order, and duplicates are preserved.
/// The comparison is exact (case-sensitive and culture-independent).
/// A character is a Unicode code point, not a byte or a UTF-16 code unit;
/// the strings may contain non-ASCII text.
/// </summary>
/// <example>
/// <code>
/// filterByPrefix [] "a" // []
/// filterByPrefix [ "abc"; "bcd"; "cde"; "array" ] "a" // [ "abc"; "array" ]
/// </code>
/// </example>
let filterByPrefix (strings: string list) (prefix: string) : string list =
    strings
    |> List.filter (fun s -> s.StartsWith(prefix, StringComparison.Ordinal))
