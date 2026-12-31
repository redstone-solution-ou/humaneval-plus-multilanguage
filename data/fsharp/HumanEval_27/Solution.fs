module Solution

open System.Collections.Generic
open System.Globalization
open System.Text

/// The mappings that the simple invariant conversions of .NET do not give.
let private specialMappings: IDictionary<int, string> =
    let single =
        [ // Uppercase to lowercase
          0x0130, "i\u0307"
          0x1E9E, "\u00DF"
          0x2126, "\u03C9"
          0x212A, "k"
          0x212B, "\u00E5"
          // Lowercase to uppercase
          0x00B5, "\u039C"
          0x00DF, "SS"
          0x0131, "I"
          0x0149, "\u02BCN"
          0x017F, "S"
          0x01F0, "J\u030C"
          0x0345, "\u0399"
          0x0390, "\u0399\u0308\u0301"
          0x03B0, "\u03A5\u0308\u0301"
          0x0587, "\u0535\u0552"
          0x1E96, "H\u0331"
          0x1E97, "T\u0308"
          0x1E98, "W\u030A"
          0x1E99, "Y\u030A"
          0x1E9A, "A\u02BE"
          0x1F50, "\u03A5\u0313"
          0x1F52, "\u03A5\u0313\u0300"
          0x1F54, "\u03A5\u0313\u0301"
          0x1F56, "\u03A5\u0313\u0342"
          0x1FB2, "\u1FBA\u0399"
          0x1FB3, "\u0391\u0399"
          0x1FB4, "\u0386\u0399"
          0x1FB6, "\u0391\u0342"
          0x1FB7, "\u0391\u0342\u0399"
          0x1FC2, "\u1FCA\u0399"
          0x1FC3, "\u0397\u0399"
          0x1FC4, "\u0389\u0399"
          0x1FC6, "\u0397\u0342"
          0x1FC7, "\u0397\u0342\u0399"
          0x1FD2, "\u0399\u0308\u0300"
          0x1FD3, "\u0399\u0308\u0301"
          0x1FD6, "\u0399\u0342"
          0x1FD7, "\u0399\u0308\u0342"
          0x1FE2, "\u03A5\u0308\u0300"
          0x1FE3, "\u03A5\u0308\u0301"
          0x1FE4, "\u03A1\u0313"
          0x1FE6, "\u03A5\u0342"
          0x1FE7, "\u03A5\u0308\u0342"
          0x1FF2, "\u1FFA\u0399"
          0x1FF3, "\u03A9\u0399"
          0x1FF4, "\u038F\u0399"
          0x1FF6, "\u03A9\u0342"
          0x1FF7, "\u03A9\u0342\u0399"
          0xFB00, "FF"
          0xFB01, "FI"
          0xFB02, "FL"
          0xFB03, "FFI"
          0xFB04, "FFL"
          0xFB05, "ST"
          0xFB06, "ST"
          0xFB13, "\u0544\u0546"
          0xFB14, "\u0544\u0535"
          0xFB15, "\u0544\u053B"
          0xFB16, "\u054E\u0546"
          0xFB17, "\u0544\u053D" ]

    // Greek lowercase letters with an iota subscript.
    let iotaSubscript =
        [ for (lower, upper) in [ (0x1F80, 0x1F08); (0x1F90, 0x1F28); (0x1FA0, 0x1F68) ] do
              for i in 0..7 do
                  yield (lower + i, Rune(upper + i).ToString() + "\u0399") ]

    dict (single @ iotaSubscript)

/// Characters that the Final_Sigma rule skips, in addition to some categories.
let private wordPunctuation =
    set
        [ 0x0027; 0x002E; 0x003A; 0x00B7; 0x0387; 0x055F; 0x05F4; 0x2018; 0x2019
          0x2024; 0x2027; 0xFE13; 0xFE52; 0xFE55; 0xFF07; 0xFF0E; 0xFF1A ]

let private isCaseIgnorable (rune: Rune) : bool =
    match Rune.GetUnicodeCategory rune with
    | UnicodeCategory.NonSpacingMark
    | UnicodeCategory.EnclosingMark
    | UnicodeCategory.Format
    | UnicodeCategory.ModifierLetter
    | UnicodeCategory.ModifierSymbol -> true
    | _ -> wordPunctuation.Contains rune.Value

let private isCased (rune: Rune) : bool =
    match Rune.GetUnicodeCategory rune with
    | UnicodeCategory.UppercaseLetter
    | UnicodeCategory.LowercaseLetter
    | UnicodeCategory.TitlecaseLetter -> true
    | _ ->
        let v = rune.Value

        v = 0x00AA
        || v = 0x00BA
        || (v >= 0x1F130 && v <= 0x1F149)
        || (v >= 0x1F150 && v <= 0x1F169)
        || (v >= 0x1F170 && v <= 0x1F189)
        || Rune.ToLowerInvariant rune <> rune
        || Rune.ToUpperInvariant rune <> rune

/// Tells if the capital sigma at the index is at the end of a word.
let private isFinalSigma (runes: Rune[]) (index: int) : bool =
    let rec reachesCased step i =
        if i < 0 || i >= runes.Length then false
        elif isCaseIgnorable runes.[i] then reachesCased step (i + step)
        else isCased runes.[i]

    reachesCased -1 (index - 1) && not (reachesCased 1 (index + 1))

let private flipRune (rune: Rune) : string =
    match specialMappings.TryGetValue rune.Value with
    | true, mapped -> mapped
    | _ ->
        if Rune.GetUnicodeCategory rune = UnicodeCategory.TitlecaseLetter then
            rune.ToString()
        else
            let lower = Rune.ToLowerInvariant rune

            if lower <> rune then
                lower.ToString()
            else
                (Rune.ToUpperInvariant rune).ToString()

/// Flips the case of each character of a string: lowercase characters become
/// uppercase, and uppercase characters become lowercase. All other characters
/// stay unchanged.
///
/// The string can hold non-ASCII text. A character is a Unicode code point, not
/// a byte or a UTF-16 unit (a .NET char). The conversion does not depend on the
/// current culture, and it uses the full Unicode case mappings:
///   - One character can become several characters: "ß" becomes "SS".
///   - Titlecase characters, such as "ǅ" (U+01C5), stay unchanged.
///   - "Σ" becomes "ς" at the end of a word, and "σ" elsewhere (the Final_Sigma
///     rule of Unicode, applied to the input string).
///
/// Examples:
///   flipCase "Hello" = "hELLO"
let flipCase (text: string) : string =
    let runes = [| for rune in text.EnumerateRunes() -> rune |]

    runes
    |> Array.mapi (fun i rune ->
        if rune.Value = 0x03A3 then
            (if isFinalSigma runes i then "\u03C2" else "\u03C3")
        else
            flipRune rune)
    |> String.concat ""
