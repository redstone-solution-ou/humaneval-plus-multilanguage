module Solution

open System

/// <summary>
/// Returns the sum of the character codes (ASCII codes) of the uppercase
/// characters of the string <c>s</c>. All other characters are ignored.
/// </summary>
/// <example>
/// <code>
/// digitSum ""        // 0L
/// digitSum "abAB"    // 131L
/// digitSum "abcCd"   // 67L
/// digitSum "helloE"  // 69L
/// digitSum "woArBld" // 131L
/// digitSum "aAaaaXa" // 153L
/// </code>
/// </example>
let digitSum (s: string) : int64 =
    s |> Seq.sumBy (fun ch -> if Char.IsUpper ch then int64 ch else 0L)
