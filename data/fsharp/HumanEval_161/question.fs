module Solution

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
    failwith "not implemented"
