module Solution

let private isVowel (ch: char) : bool =
    "aeiouAEIOU".IndexOf ch >= 0

/// <summary>
/// Returns the number of vowels in <paramref name="s"/>, a string representing a word.
/// Vowels in this case are 'a', 'e', 'i', 'o' and 'u', in lower or upper case.
/// Here, 'y' (or 'Y') is also a vowel, but only when it is at the end of the given word.
/// </summary>
/// <example>
/// <code>
/// vowelsCount "abcde" // 2L
/// vowelsCount "ACEDY" // 3L
/// </code>
/// </example>
let vowelsCount (s: string) : int64 =
    let count = s |> Seq.filter isVowel |> Seq.length |> int64

    if s.Length > 0 && (s.[s.Length - 1] = 'y' || s.[s.Length - 1] = 'Y') then
        count + 1L
    else
        count
