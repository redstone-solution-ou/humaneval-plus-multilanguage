module Solution

/// The result of `splitWords`.
type SplitResult =
    /// The words of the text, in order.
    | Words of string list
    /// The number of lower-case letters with an odd position in the alphabet.
    | Count of int64

let private isOddLowerCase (ch: char) : bool =
    ch >= 'a' && ch <= 'z' && (int ch - int 'a') % 2 = 1

/// Given a string of words, returns `Words` with the list of words split on whitespace.
/// If there is no whitespace in the text, splits on commas ',' instead.
/// If there are no commas either, returns `Count` with the number of lower-case letters
/// that have an odd position in the alphabet, where 'a' is at position 0, 'b' at
/// position 1, ... and 'z' at position 25.
///
/// Examples:
///     splitWords "Hello world!" = Words ["Hello"; "world!"]
///     splitWords "Hello,world!" = Words ["Hello"; "world!"]
///     splitWords "abcdef" = Count 3L
let splitWords (txt: string) : SplitResult =
    if txt |> Seq.exists System.Char.IsWhiteSpace then
        // An empty separator array makes String.Split split on whitespace.
        Words(txt.Split(([||]: char[]), System.StringSplitOptions.RemoveEmptyEntries) |> List.ofArray)
    elif txt |> Seq.contains ',' then
        // A word is never empty: a run of commas separates two words.
        Words(txt.Split([| ',' |], System.StringSplitOptions.RemoveEmptyEntries) |> List.ofArray)
    else
        txt |> Seq.filter isOddLowerCase |> Seq.length |> int64 |> Count
