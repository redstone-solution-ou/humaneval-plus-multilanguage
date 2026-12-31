module Solution

/// Tests whether the suffix of the text that begins at the given index is a palindrome.
let private isPalindromeFrom (text: string) (start: int) : bool =
    let length = text.Length - start

    seq { 0 .. length / 2 - 1 }
    |> Seq.forall (fun i -> text[start + i] = text[text.Length - 1 - i])

/// Finds the shortest palindrome that begins with the supplied string.
///
/// The idea of the algorithm is simple:
/// - Find the longest suffix of the supplied string that is a palindrome.
/// - Append to the end of the string the reverse of the prefix that comes
///   before this palindromic suffix.
///
/// Examples:
///
///     makePalindrome ""     // ""
///     makePalindrome "cat"  // "catac"
///     makePalindrome "cata" // "catac"
let makePalindrome (text: string) : string =
    let start = seq { 0 .. text.Length } |> Seq.find (isPalindromeFrom text)
    let reversedPrefix = text.Substring(0, start).ToCharArray() |> Array.rev
    text + System.String(reversedPrefix)
