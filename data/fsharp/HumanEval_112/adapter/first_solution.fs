module Solution

/// <summary>
/// Deletes from <paramref name="s"/> every character that occurs in <paramref name="c"/>,
/// then checks whether the resulting string is a palindrome.
/// A string is a palindrome if it reads the same backward as forward.
/// Returns a tuple of the resulting string and the outcome of the check.
/// </summary>
/// <example>
/// <code>
/// reverseDelete "abcde" "ae"         // ("bcd", false)
/// reverseDelete "abcdef" "b"         // ("acdef", false)
/// reverseDelete "abcdedcba" "ab"     // ("cdedc", true)
/// </code>
/// </example>
let reverseDelete (s: string) (c: string) : string * bool =
    let removed = Set.ofSeq c
    let kept = s |> String.filter (fun ch -> not (Set.contains ch removed))
    let chars = kept.ToCharArray()
    (kept, chars = Array.rev chars)
