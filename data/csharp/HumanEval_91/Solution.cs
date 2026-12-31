using System.Text.RegularExpressions;

public static class Solution
{
    /// <summary>
    /// You'll be given a string of words, and your task is to count the number
    /// of boredoms. A boredom is a sentence that starts with the word "I".
    /// Sentences are delimited by '.', '?' or '!'.
    /// </summary>
    /// <param name="s">The string of words to examine.</param>
    /// <returns>The number of boredoms in <paramref name="s"/>.</returns>
    /// <example>
    /// <code>
    /// Solution.IsBored("Hello world") // returns 0
    /// Solution.IsBored("The sky is blue. The sun is shining. I love this weather") // returns 1
    /// </code>
    /// </example>
    public static long IsBored(string s)
    {
        return Regex.Split(s, @"[.?!]")
            .LongCount(sentence => sentence.Trim().StartsWith("I ", StringComparison.Ordinal));
    }
}
