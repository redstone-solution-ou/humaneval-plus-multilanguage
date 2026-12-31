module Solution

/// Returns an ordered version of the string `s`.
///
/// In the ordered version, each word (words are separated by spaces) is replaced
/// by a new word whose characters are arranged in ascending order of their
/// ASCII values.
///
/// Note: the order of the words and the blank spaces of the sentence are kept.
///
/// For example:
///     antiShuffle "Hi" returns "Hi"
///     antiShuffle "hello" returns "ehllo"
///     antiShuffle "Hello World!!!" returns "Hello !!!Wdlor"
let antiShuffle (s: string) : string =
    s.Split(' ')
    |> Array.map (fun word -> System.String(Array.sort (word.ToCharArray())))
    |> String.concat " "
