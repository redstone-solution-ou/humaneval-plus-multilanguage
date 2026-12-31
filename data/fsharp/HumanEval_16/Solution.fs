module Solution

/// <summary>
/// Given a string, finds out how many distinct characters (regardless of case) it consists of.
/// </summary>
/// <remarks>
/// A character is a Unicode code point, not a byte or a UTF-16 code unit: a surrogate pair
/// is one character. Two characters are the same when their lowercase forms
/// (culture-invariant) are equal.
/// </remarks>
/// <example>
/// <code>
/// countDistinctCharacters "xyzXYZ" // 3L
/// countDistinctCharacters "Jerry"  // 4L
/// </code>
/// </example>
let countDistinctCharacters (text: string) : int64 =
    text.EnumerateRunes()
    |> Seq.map (fun rune -> System.Text.Rune.ToLowerInvariant(rune))
    |> Seq.distinct
    |> Seq.length
    |> int64
