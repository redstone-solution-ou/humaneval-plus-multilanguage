module Solution

let private isDigit (ch: char) : bool = ch >= '0' && ch <= '9'

let private isLatinLetter (ch: char) : bool =
    (ch >= 'a' && ch <= 'z') || (ch >= 'A' && ch <= 'Z')

/// Checks whether a string is a valid file name.
/// Returns "Yes" if the file name is valid, and "No" otherwise.
///
/// A file name is valid if and only if all the following conditions are met:
/// - It contains at most three digits ('0'-'9').
/// - It contains exactly one dot '.'.
/// - The substring before the dot is not empty, and it starts with a letter
///   from the Latin alphabet ('a'-'z' and 'A'-'Z').
/// - The substring after the dot is one of "txt", "exe" and "dll".
///
/// A character is a Unicode code point, not a byte or a UTF-16 code unit.
///
/// Examples:
///   fileNameCheck "example.txt" = "Yes"
///   fileNameCheck "1example.dll" = "No"  // the name should start with a Latin alphabet letter
let fileNameCheck (fileName: string) : string =
    // The digits and the letters of the rules are ASCII, so a UTF-16 code unit
    // of a surrogate pair never matches one.
    let digitCount = fileName |> Seq.filter isDigit |> Seq.length

    match fileName.Split('.') with
    | [| stem; ("txt" | "exe" | "dll") |] when
        digitCount <= 3 && stem.Length > 0 && isLatinLetter stem.[0]
        ->
        "Yes"
    | _ -> "No"
