public static class Solution
{
    /// <summary>
    /// Given a string that represents lowercase letters separated by spaces, returns a dictionary
    /// that maps each letter with the most repetitions to its count.
    /// If several letters have the same highest count, returns all of them.
    /// </summary>
    /// <remarks>
    /// The letters may be non-ASCII. A letter is one Unicode code point, not a byte or a UTF-16
    /// code unit, so a key of the result can be a string of two <c>char</c> values.
    /// The order of the entries in the dictionary does not matter.
    /// </remarks>
    /// <param name="test">The letters, separated by spaces. It can be empty.</param>
    /// <returns>The most frequent letters, each with its number of occurrences.</returns>
    /// <example>
    /// <code>
    /// Histogram("a b c")     // { ["a"] = 1, ["b"] = 1, ["c"] = 1 }
    /// Histogram("a b b a")   // { ["a"] = 2, ["b"] = 2 }
    /// Histogram("a b c a b") // { ["a"] = 2, ["b"] = 2 }
    /// Histogram("b b b b a") // { ["b"] = 4 }
    /// Histogram("")          // { }
    /// </code>
    /// </example>
    public static Dictionary<string, long> Histogram(string test)
    {
        var counts = new Dictionary<string, long>();
        long max = 0;
        foreach (string letter in test.Split(' ', StringSplitOptions.RemoveEmptyEntries))
        {
            long count = counts.GetValueOrDefault(letter) + 1;
            counts[letter] = count;
            max = Math.Max(max, count);
        }

        return counts
            .Where(entry => entry.Value == max)
            .ToDictionary(entry => entry.Key, entry => entry.Value);
    }
}
