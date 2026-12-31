module Solution

let private shift = 2 * 2

let private rotate (c: char) : char =
    if c >= 'a' && c <= 'z' then
        char ((int c - int 'a' + shift) % 26 + int 'a')
    else
        c

/// <summary>
/// Returns the string <paramref name="s"/> encrypted with the alphabet being rotated.
/// The alphabet is rotated so that each lowercase letter ('a' to 'z') shifts down by
/// two multiplied by two places, and wraps around after 'z'.
/// All other characters stay unchanged.
/// </summary>
/// <example>
/// <code>
/// encrypt "hi" // "lm"
/// encrypt "asdfghjkl" // "ewhjklnop"
/// encrypt "gf" // "kj"
/// encrypt "et" // "ix"
/// </code>
/// </example>
let encrypt (s: string) : string =
    String.map rotate s
