module Solution

/// <summary>
/// Returns a string containing the space-delimited numbers from 0 up to <paramref name="n"/>, inclusive.
/// </summary>
/// <example>
/// <code>
/// stringSequence 0L // "0"
/// stringSequence 5L // "0 1 2 3 4 5"
/// </code>
/// </example>
let stringSequence (n: int64) : string =
    seq { 0L .. n } |> Seq.map string |> String.concat " "
