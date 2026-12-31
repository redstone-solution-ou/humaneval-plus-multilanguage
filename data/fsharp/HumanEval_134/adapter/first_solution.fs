module Solution

let private isLetter (ch: char) : bool =
    (ch >= 'a' && ch <= 'z') || (ch >= 'A' && ch <= 'Z')

/// Returns true if the last character of the given string is an alphabetical
/// character (an English letter, 'a'-'z' or 'A'-'Z') and is not a part of a word,
/// and false otherwise.
/// Note: a "word" is a group of characters separated by spaces.
///
/// Examples:
///   checkIfLastCharIsALetter "apple pie" = false
///   checkIfLastCharIsALetter "apple pi e" = true
///   checkIfLastCharIsALetter "apple pi e " = false
///   checkIfLastCharIsALetter "" = false
let checkIfLastCharIsALetter (txt: string) : bool =
    let n = txt.Length
    n > 0 && isLetter txt[n - 1] && (n = 1 || txt[n - 2] = ' ')
