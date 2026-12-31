public static class Solution
{
    /// <summary>
    /// Checks whether a string that represents a file's name is valid.
    /// Returns <c>"Yes"</c> if the file's name is valid, and <c>"No"</c> otherwise.
    /// </summary>
    /// <remarks>
    /// A file's name is considered to be valid if and only if all the following conditions are met:
    /// <list type="bullet">
    /// <item><description>There are no more than three digits ('0'-'9') in the file's name.</description></item>
    /// <item><description>The file's name contains exactly one dot '.'.</description></item>
    /// <item><description>The substring before the dot is not empty, and it starts with a letter
    /// from the Latin alphabet ('a'-'z' and 'A'-'Z').</description></item>
    /// <item><description>The substring after the dot is one of these: "txt", "exe", "dll"
    /// (lowercase only).</description></item>
    /// </list>
    /// The file's name may contain non-ASCII text. A character is a Unicode code point,
    /// not a byte or a UTF-16 code unit.
    /// </remarks>
    /// <param name="fileName">The file's name to check.</param>
    /// <returns><c>"Yes"</c> if the file's name is valid; otherwise, <c>"No"</c>.</returns>
    /// <example>
    /// <code>
    /// Solution.FileNameCheck("example.txt")  // => "Yes"
    /// Solution.FileNameCheck("1example.dll") // => "No" (the name should start with a Latin alphabet letter)
    /// </code>
    /// </example>
    public static string FileNameCheck(string fileName)
    {
        // Every character that matters here is ASCII, and an ASCII code point is always
        // a single UTF-16 unit that never occurs inside a surrogate pair.
        string[] parts = fileName.Split('.');
        bool isValid = parts.Length == 2
            && parts[0].Length > 0
            && char.IsAsciiLetter(parts[0][0])
            && parts[1] is "txt" or "exe" or "dll"
            && fileName.Count(char.IsAsciiDigit) <= 3;
        return isValid ? "Yes" : "No";
    }
}
