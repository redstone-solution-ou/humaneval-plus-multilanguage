module Solution

let private isUpperVowel (ch: char) : bool =
    match ch with
    | 'A' | 'E' | 'I' | 'O' | 'U' -> true
    | _ -> false

/// <summary>
/// Given a string <c>s</c>, counts the uppercase vowels ('A', 'E', 'I', 'O', 'U')
/// at even (zero-based) indices.
/// </summary>
/// <example>
/// <code>
/// countUpper "aBCdEf"  // returns 1L
/// countUpper "abcdefg" // returns 0L
/// countUpper "dBBE"    // returns 0L
/// </code>
/// </example>
let countUpper (s: string) : int64 =
    let mutable count = 0L
    for i in 0 .. 2 .. s.Length - 1 do
        if isUpperVowel s.[i] then
            count <- count + 1L
    count
