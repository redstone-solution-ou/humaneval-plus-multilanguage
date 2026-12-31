module Solution

/// <summary>
/// Finds how many times a given substring can be found in the original string.
/// Overlapping occurrences are counted.
/// </summary>
/// <example>
/// <code>
/// howManyTimes "" "a"      // 0L
/// howManyTimes "aaa" "a"   // 3L
/// howManyTimes "aaaa" "aa" // 3L
/// </code>
/// </example>
let howManyTimes (text: string) (substring: string) : int64 =
    seq { 0 .. text.Length - substring.Length }
    |> Seq.filter (fun i -> System.String.CompareOrdinal(text, i, substring, 0, substring.Length) = 0)
    |> Seq.length
    |> int64
