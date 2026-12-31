module Solution

/// <summary>
/// Returns the length of the given string, in characters.
/// </summary>
/// <remarks>
/// A character is a Unicode code point, not a byte or a UTF-16 code unit:
/// a surrogate pair counts as one character.
/// </remarks>
/// <example>
/// <code>
/// strlen ""           // 0L
/// strlen "abc"        // 3L
/// strlen "\U0001F600" // 1L
/// </code>
/// </example>
let strlen (text: string) : int64 =
    let mutable count = 0L

    for _ in text.EnumerateRunes() do
        count <- count + 1L

    count
