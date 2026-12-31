public static class Solution
{
    /// <summary>
    /// Splits a string of words separated by commas or spaces into an array of its words.
    /// </summary>
    /// <remarks>
    /// Any run of commas and whitespace characters counts as a single separator,
    /// so the result never contains empty words. If the string has no words,
    /// the result is an empty array.
    /// </remarks>
    /// <param name="s">The words, separated by commas or spaces.</param>
    /// <returns>The words of <paramref name="s"/>, in their original order.</returns>
    /// <example>
    /// <code>
    /// WordsString("Hi, my name is John") // returns ["Hi", "my", "name", "is", "John"]
    /// WordsString("One, two, three, four, five, six") // returns ["One", "two", "three", "four", "five", "six"]
    /// </code>
    /// </example>
    public static string[] WordsString(string s)
    {
        // A null separator array makes Split use all whitespace characters.
        return s.Replace(',', ' ').Split(default(char[]), StringSplitOptions.RemoveEmptyEntries);
    }
}
