module Solution

/// <summary>
/// Filters a list of strings, keeping only the ones that contain the given substring.
/// The order of the strings is preserved.
/// </summary>
/// <example>
/// <code>
/// filterBySubstring [] "a" // []
/// filterBySubstring ["abc"; "bacd"; "cde"; "array"] "a" // ["abc"; "bacd"; "array"]
/// </code>
/// </example>
let filterBySubstring (strings: string list) (substring: string) : string list =
    strings |> List.filter (fun s -> s.Contains(substring))
