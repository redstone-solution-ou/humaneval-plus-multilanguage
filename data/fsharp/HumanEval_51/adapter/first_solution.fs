module Solution

let private isVowel (ch: char) : bool =
    match ch with
    | 'a' | 'e' | 'i' | 'o' | 'u'
    | 'A' | 'E' | 'I' | 'O' | 'U' -> true
    | _ -> false

/// <summary>
/// Returns <paramref name="text"/> without its vowels
/// (a, e, i, o and u, in lower case or upper case).
/// </summary>
/// <example>
/// <code>
/// removeVowels ""                  // ""
/// removeVowels "abcdef\nghijklm"   // "bcdf\nghjklm"
/// removeVowels "abcdef"            // "bcdf"
/// removeVowels "aaaaa"             // ""
/// removeVowels "aaBAA"             // "B"
/// removeVowels "zbcd"              // "zbcd"
/// </code>
/// </example>
let removeVowels (text: string) : string =
    String.filter (fun ch -> not (isVowel ch)) text
