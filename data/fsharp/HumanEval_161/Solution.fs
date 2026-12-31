module Solution

open System.Globalization
open System.Text

/// Full Unicode uppercase mapping of one lowercase character.
/// Rune.ToUpperInvariant only has the one-to-one mappings.
let private toUpperFull (r: Rune) : string =
    let withIota (offset: int) = string (char (r.Value - offset)) + "\u0399"

    match r.Value with
    | 0x00DF -> "SS"
    | 0x0131 -> "I"
    | 0x017F -> "S"
    | 0x0149 -> "\u02BCN"
    | 0x01F0 -> "J\u030C"
    | 0x0390 | 0x1FD3 -> "\u0399\u0308\u0301"
    | 0x03B0 | 0x1FE3 -> "\u03A5\u0308\u0301"
    | 0x0587 -> "\u0535\u0552"
    | 0x1E96 -> "H\u0331"
    | 0x1E97 -> "T\u0308"
    | 0x1E98 -> "W\u030A"
    | 0x1E99 -> "Y\u030A"
    | 0x1E9A -> "A\u02BE"
    | 0x1F50 -> "\u03A5\u0313"
    | 0x1F52 -> "\u03A5\u0313\u0300"
    | 0x1F54 -> "\u03A5\u0313\u0301"
    | 0x1F56 -> "\u03A5\u0313\u0342"
    | v when v >= 0x1F80 && v <= 0x1F87 -> withIota 0x78
    | v when v >= 0x1F90 && v <= 0x1F97 -> withIota 0x68
    | v when v >= 0x1FA0 && v <= 0x1FA7 -> withIota 0x38
    | 0x1FB2 -> "\u1FBA\u0399"
    | 0x1FB3 -> "\u0391\u0399"
    | 0x1FB4 -> "\u0386\u0399"
    | 0x1FB6 -> "\u0391\u0342"
    | 0x1FB7 -> "\u0391\u0342\u0399"
    | 0x1FC2 -> "\u1FCA\u0399"
    | 0x1FC3 -> "\u0397\u0399"
    | 0x1FC4 -> "\u0389\u0399"
    | 0x1FC6 -> "\u0397\u0342"
    | 0x1FC7 -> "\u0397\u0342\u0399"
    | 0x1FD2 -> "\u0399\u0308\u0300"
    | 0x1FD6 -> "\u0399\u0342"
    | 0x1FD7 -> "\u0399\u0308\u0342"
    | 0x1FE2 -> "\u03A5\u0308\u0300"
    | 0x1FE4 -> "\u03A1\u0313"
    | 0x1FE6 -> "\u03A5\u0342"
    | 0x1FE7 -> "\u03A5\u0308\u0342"
    | 0x1FF2 -> "\u1FFA\u0399"
    | 0x1FF3 -> "\u03A9\u0399"
    | 0x1FF4 -> "\u038F\u0399"
    | 0x1FF6 -> "\u03A9\u0342"
    | 0x1FF7 -> "\u03A9\u0342\u0399"
    | 0xFB00 -> "FF"
    | 0xFB01 -> "FI"
    | 0xFB02 -> "FL"
    | 0xFB03 -> "FFI"
    | 0xFB04 -> "FFL"
    | 0xFB05 | 0xFB06 -> "ST"
    | 0xFB13 -> "\u0544\u0546"
    | 0xFB14 -> "\u0544\u0535"
    | 0xFB15 -> "\u0544\u053B"
    | 0xFB16 -> "\u054E\u0546"
    | 0xFB17 -> "\u0544\u053D"
    | _ -> Rune.ToUpperInvariant(r).ToString()

/// Full Unicode lowercase mapping of one uppercase character.
let private toLowerFull (r: Rune) : string =
    match r.Value with
    | 0x0130 -> "i\u0307"
    | 0x1E9E -> "\u00DF"
    | 0x2126 -> "\u03C9"
    | 0x212A -> "k"
    | 0x212B -> "\u00E5"
    | _ -> Rune.ToLowerInvariant(r).ToString()

let private swapCase (r: Rune) : string =
    match Rune.GetUnicodeCategory(r) with
    | UnicodeCategory.UppercaseLetter -> toLowerFull r
    | UnicodeCategory.LowercaseLetter -> toUpperFull r
    | _ -> r.ToString()

/// <summary>
/// Swaps the case of each letter of <c>s</c> (lower to upper, and upper to lower),
/// and keeps every other character as it is.
/// If <c>s</c> contains no letters, returns <c>s</c> reversed instead.
/// </summary>
/// <remarks>
/// A character is a Unicode code point, not a byte or a UTF-16 code unit: a surrogate
/// pair is one character, and reversing the string must keep it intact.
/// A letter is a character of one of the Unicode letter categories (Lu, Ll, Lt, Lm, Lo).
/// A letter that is neither uppercase nor lowercase, such as '中', stays as it is, but it
/// still counts as a letter.
/// The case conversion is the full, culture-independent Unicode mapping of each single
/// character, so one letter can become several: "ß" becomes "SS".
/// </remarks>
/// <example>
/// <code>
/// solve "1234" // "4321"
/// solve "ab"   // "AB"
/// solve "#a@C" // "#A@c"
/// </code>
/// </example>
let solve (s: string) : string =
    let runes = [| for r in s.EnumerateRunes() -> r |]

    if runes |> Array.exists (fun r -> Rune.IsLetter(r)) then
        runes |> Array.map swapCase |> String.concat ""
    else
        runes
        |> Array.rev
        |> Array.map (fun r -> r.ToString())
        |> String.concat ""
