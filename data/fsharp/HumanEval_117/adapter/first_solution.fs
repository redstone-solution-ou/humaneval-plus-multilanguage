module Solution

open System

let private isConsonant (ch: char) : bool =
    Char.IsLetter ch && not ("aeiouAEIOU".Contains ch)

let private countConsonants (word: string) : int64 =
    word |> Seq.filter isConsonant |> Seq.length |> int64

/// <summary>
/// Returns all words of the string <c>s</c> that contain exactly <c>n</c> consonants,
/// in the order in which they appear in <c>s</c>.
/// If <c>s</c> is empty, the result is the empty list.
/// </summary>
/// <remarks>
/// You may assume that <c>s</c> contains only letters and spaces,
/// and that <c>n</c> is a natural number (0 or more).
/// </remarks>
/// <example>
/// <code>
/// selectWords "Mary had a little lamb" 4L  // ["little"]
/// selectWords "Mary had a little lamb" 3L  // ["Mary"; "lamb"]
/// selectWords "simple white space" 2L      // []
/// selectWords "Hello world" 4L             // ["world"]
/// selectWords "Uncle sam" 3L               // ["Uncle"]
/// </code>
/// </example>
let selectWords (s: string) (n: int64) : string list =
    s.Split([| ' '; '\t'; '\n'; '\r' |], StringSplitOptions.RemoveEmptyEntries)
    |> Array.filter (fun word -> countConsonants word = n)
    |> Array.toList
