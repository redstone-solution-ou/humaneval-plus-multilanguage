module Solution

let private swapCase (ch: char) : char =
    if System.Char.IsUpper ch then System.Char.ToLowerInvariant ch
    else System.Char.ToUpperInvariant ch

let private shiftVowel (ch: char) : char =
    if "aeiouAEIOU".IndexOf ch >= 0 then char (int ch + 2) else ch

/// Encodes a message: swaps the case of all letters, and replaces each vowel
/// of the message with the letter that appears 2 places ahead of that vowel
/// in the English alphabet.
/// Assume that the message has only letters and spaces; spaces are unchanged.
///
/// Examples:
///   encode "test" = "TGST"
///   encode "This is a message" = "tHKS KS C MGSSCGG"
let encode (message: string) : string =
    message |> String.map (swapCase >> shiftVowel)
