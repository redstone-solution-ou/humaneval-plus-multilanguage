public static class Solution
{
    /// <summary>
    /// Returns a string that contains the words of <paramref name="sentence"/> whose lengths
    /// are prime numbers. The words of the result are separated by a single space and keep
    /// the order that they have in the original sentence.
    /// </summary>
    /// <param name="sentence">
    /// A sentence of words separated by a space. Its length is between 1 and 100,
    /// and its words contain only letters.
    /// </param>
    /// <returns>
    /// The words with a prime length, joined by a space, or an empty string if there are none.
    /// </returns>
    /// <example>
    /// <code>
    /// Solution.WordsInSentence("This is a test")        // returns "is"
    /// Solution.WordsInSentence("lets go for swimming")  // returns "go for"
    /// </code>
    /// </example>
    public static string WordsInSentence(string sentence)
    {
        // A null separator splits on any white space.
        var words = sentence.Split((char[]?)null, StringSplitOptions.RemoveEmptyEntries);
        return string.Join(" ", words.Where(word => IsPrime(word.Length)));
    }

    private static bool IsPrime(int n)
    {
        if (n < 2)
        {
            return false;
        }

        for (int d = 2; d * d <= n; d++)
        {
            if (n % d == 0)
            {
                return false;
            }
        }

        return true;
    }
}
