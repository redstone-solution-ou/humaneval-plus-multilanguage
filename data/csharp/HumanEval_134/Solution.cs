public static class Solution
{
    /// <summary>
    /// Returns <c>true</c> if the last character of the given string is an alphabetical
    /// character (an English letter, <c>a</c>-<c>z</c> or <c>A</c>-<c>Z</c>) and is not
    /// a part of a word, and <c>false</c> otherwise.
    /// </summary>
    /// <remarks>
    /// A "word" is a group of characters separated by spaces. A single letter
    /// on its own does not count as being a part of a word.
    /// </remarks>
    /// <param name="text">The string to check. It may be empty.</param>
    /// <returns>
    /// <c>true</c> if the string ends with a letter that stands alone; otherwise, <c>false</c>.
    /// </returns>
    /// <example>
    /// <code>
    /// CheckIfLastCharIsALetter("apple pie")   // false
    /// CheckIfLastCharIsALetter("apple pi e")  // true
    /// CheckIfLastCharIsALetter("apple pi e ") // false
    /// CheckIfLastCharIsALetter("")            // false
    /// </code>
    /// </example>
    public static bool CheckIfLastCharIsALetter(string text)
    {
        if (text.Length == 0 || !char.IsAsciiLetter(text[^1]))
        {
            return false;
        }

        return text.Length == 1 || text[^2] == ' ';
    }
}
