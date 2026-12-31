module Solution

/// The result of `splitWords`.
type SplitResult =
    /// The words of the text, in order.
    | Words of string list
    /// The number of lower-case letters with an odd position in the alphabet.
    | Count of int64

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
    failwith "not implemented"
