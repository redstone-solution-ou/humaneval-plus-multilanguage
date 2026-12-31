public static class Solution
{
    /// <summary>
    /// Returns an ordered version of the given string.
    /// The ordered version of a string is a string where each word (words are separated by spaces)
    /// is replaced by a new word whose characters are arranged in ascending order
    /// based on their ASCII value.
    /// </summary>
    /// <remarks>
    /// The order of the words and the blank spaces in the sentence must be kept.
    /// </remarks>
    /// <param name="s">The string to order.</param>
    /// <returns>The string with the characters of each word sorted.</returns>
    /// <example>
    /// <code>
    /// Solution.AntiShuffle("Hi")             // returns "Hi"
    /// Solution.AntiShuffle("hello")          // returns "ehllo"
    /// Solution.AntiShuffle("Hello World!!!") // returns "Hello !!!Wdlor"
    /// </code>
    /// </example>
    public static string AntiShuffle(string s)
    {
        return string.Join(' ', s.Split(' ').Select(SortWord));
    }

    private static string SortWord(string word)
    {
        char[] chars = word.ToCharArray();
        Array.Sort(chars);
        return new string(chars);
    }
}
