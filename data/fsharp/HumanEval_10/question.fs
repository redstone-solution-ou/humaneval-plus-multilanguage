module Solution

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
    failwith "not implemented"
