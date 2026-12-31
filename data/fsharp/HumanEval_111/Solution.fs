module Solution

/// <summary>
/// Given a string of space-separated lowercase letters, returns a map from the
/// most repeated letter to its number of occurrences.
/// If several letters share the highest count, all of them are returned.
/// </summary>
/// <remarks>
/// A letter is a single Unicode code point, not a byte or a UTF-16 code unit. It may be
/// non-ASCII and may take two <c>char</c> values, so each key of the map is a
/// <c>string</c> that holds one letter.
/// The separator is the space character ' '. Empty pieces between spaces are not letters.
/// If the string has no letters, the result is the empty map.
/// </remarks>
/// <example>
/// <code>
/// histogram "a b c"     = Map.ofList [ ("a", 1L); ("b", 1L); ("c", 1L) ]
/// histogram "a b b a"   = Map.ofList [ ("a", 2L); ("b", 2L) ]
/// histogram "a b c a b" = Map.ofList [ ("a", 2L); ("b", 2L) ]
/// histogram "b b b b a" = Map.ofList [ ("b", 4L) ]
/// histogram ""          = Map.empty
/// </code>
/// </example>
let histogram (test: string) : Map<string, int64> =
    let counts =
        test.Split(' ')
        |> Array.filter (fun letter -> letter <> "")
        |> Array.countBy id

    if Array.isEmpty counts then
        Map.empty
    else
        let highest = counts |> Array.map snd |> Array.max

        counts
        |> Array.filter (fun (_, count) -> count = highest)
        |> Array.map (fun (letter, count) -> letter, int64 count)
        |> Map.ofArray
