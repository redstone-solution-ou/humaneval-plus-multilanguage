public static class Solution
{
    /// <summary>
    /// Swaps the case of every letter of <paramref name="s"/>: a lowercase letter becomes
    /// uppercase and an uppercase letter becomes lowercase. Every other character stays as it is.
    /// If the string contains no letters, returns the string reversed instead.
    /// </summary>
    /// <remarks>
    /// <para>
    /// A character is a Unicode code point, not a byte or a UTF-16 code unit: a surrogate pair
    /// is one character, and reversing the string must keep it intact.
    /// </para>
    /// <para>
    /// A letter is a code point of one of the Unicode letter categories (Lu, Ll, Lt, Lm, Lo).
    /// A letter that is neither uppercase nor lowercase (for example '中') stays as it is, but it
    /// still counts as a letter. Case conversion is culture-independent, is applied to each
    /// character on its own, and uses the full Unicode case mappings, so one letter can become
    /// several characters (for example "ß" becomes "SS").
    /// </para>
    /// </remarks>
    /// <example>
    /// <code>
    /// Solve("1234") == "4321"
    /// Solve("ab") == "AB"
    /// Solve("#a@C") == "#A@c"
    /// </code>
    /// </example>
    /// <param name="s">The string to transform.</param>
    /// <returns>The resulting string.</returns>
    public static string Solve(string s)
    {
        throw new NotImplementedException();
    }
}
