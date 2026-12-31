public static class Solution
{
    /// <summary>
    /// Flips the case of each character of a string: lowercase characters become
    /// uppercase, and uppercase characters become lowercase.
    /// </summary>
    /// <remarks>
    /// A character is a Unicode code point, not a byte or a UTF-16 code unit.
    /// The conversion uses the full, culture-independent Unicode case mappings, so one
    /// character can become several (for example, "ß" becomes "SS"), and an uppercase
    /// "Σ" at the end of a word becomes the final form "ς". Characters that are neither
    /// lowercase nor uppercase, including titlecase characters such as "ǅ", stay unchanged.
    /// </remarks>
    /// <param name="text">The string to convert.</param>
    /// <returns>The string with the case of each character flipped.</returns>
    /// <example>
    /// <code>
    /// Solution.FlipCase("Hello") // "hELLO"
    /// </code>
    /// </example>
    public static string FlipCase(string text)
    {
        throw new NotImplementedException();
    }
}
