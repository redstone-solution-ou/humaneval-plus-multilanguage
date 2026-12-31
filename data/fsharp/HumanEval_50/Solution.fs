module Solution

open System

/// Returns the string encoded by shifting every character by 5 in the alphabet.
/// A character is a Unicode code point, not a byte or a UTF-16 unit.
/// A code point c becomes the letter at the 0-based position (c + 5 - 97) modulo 26
/// of the alphabet 'a'..'z', where 97 is the code of 'a' and the modulo is never negative.
let encodeShift (s: string) : string =
    let chars =
        [| for r in s.EnumerateRunes() do
               let position = ((r.Value + 5 - int 'a') % 26 + 26) % 26
               yield char (position + int 'a') |]
    String(chars)

/// Takes as input a string encoded with the encodeShift function. Returns the decoded string.
///
/// A character is a Unicode code point, not a byte or a UTF-16 unit.
/// The input can also hold characters outside 'a'..'z', including non-ASCII ones. The same rule
/// applies to every character: a code point c becomes the letter at the 0-based position
/// (c - 5 - 97) modulo 26 of the alphabet 'a'..'z', where the modulo is never negative.
/// So the result has exactly one letter from 'a' to 'z' for each code point of the input.
///
/// Examples:
///   decodeShift "mjqqt" = "hello"
///   decodeShift "abc" = "vwx"
///   decodeShift "\u00e9" = "b"
let decodeShift (s: string) : string =
    let chars =
        [| for r in s.EnumerateRunes() do
               let position = ((r.Value - 5 - int 'a') % 26 + 26) % 26
               yield char (position + int 'a') |]
    String(chars)
