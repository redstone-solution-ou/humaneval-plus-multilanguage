module Solution

/// <summary>
/// Checks whether two words are made up of the same set of characters,
/// regardless of the order of the characters and of how often each one occurs.
/// </summary>
/// <example>
/// <code>
/// sameChars "eabcdzzzz" "dddzzzzzzzddeddabc" // true
/// sameChars "abcd" "dddddddabc"              // true
/// sameChars "dddddddabc" "abcd"              // true
/// sameChars "eabcd" "dddddddabc"             // false
/// sameChars "abcd" "dddddddabce"             // false
/// sameChars "eabcdzzzz" "dddzzzzzzzddddabc"  // false
/// </code>
/// </example>
let sameChars (s0: string) (s1: string) : bool =
    Set.ofSeq s0 = Set.ofSeq s1
