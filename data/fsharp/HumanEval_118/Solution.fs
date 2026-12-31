module Solution

let private isVowel (ch: char) : bool = "aeiouAEIOU".Contains ch

/// <summary>
/// Finds the vowel that stands between two consonants and is closest to the
/// right side of the word (case sensitive).
/// </summary>
/// <remarks>
/// Vowels at the beginning and at the end of the word do not count.
/// Returns the empty string if no vowel meets the condition above.
/// You may assume that the word contains English letters only.
/// </remarks>
/// <example>
/// <code>
/// getClosestVowel "yogurt" // "u"
/// getClosestVowel "FULL"   // "U"
/// getClosestVowel "quick"  // ""
/// getClosestVowel "ab"     // ""
/// </code>
/// </example>
let getClosestVowel (word: string) : string =
    let isEnclosedVowel i =
        isVowel word[i] && not (isVowel word[i - 1]) && not (isVowel word[i + 1])

    [ 1 .. word.Length - 2 ]
    |> List.tryFindBack isEnclosedVowel
    |> Option.map (fun i -> string word[i])
    |> Option.defaultValue ""
