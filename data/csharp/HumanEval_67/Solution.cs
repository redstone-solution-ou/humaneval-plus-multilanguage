using System.Globalization;

public static class Solution
{
    /// <summary>
    /// Returns the number of mangoes in a basket that contains only apples, oranges and mangoes.
    /// </summary>
    /// <param name="s">
    /// A string that gives the number of apples and the number of oranges in the basket,
    /// for example <c>"5 apples and 6 oranges"</c>.
    /// </param>
    /// <param name="n">The total number of fruits in the basket.</param>
    /// <returns>The number of mangoes in the basket.</returns>
    /// <example>
    /// <code>
    /// Solution.FruitDistribution("5 apples and 6 oranges", 19)    // 19 - 5 - 6 = 8
    /// Solution.FruitDistribution("0 apples and 1 oranges", 3)     // 3 - 0 - 1 = 2
    /// Solution.FruitDistribution("2 apples and 3 oranges", 100)   // 100 - 2 - 3 = 95
    /// Solution.FruitDistribution("100 apples and 1 oranges", 120) // 120 - 100 - 1 = 19
    /// </code>
    /// </example>
    public static long FruitDistribution(string s, long n)
    {
        long counted = 0;
        foreach (string word in s.Split(' ', StringSplitOptions.RemoveEmptyEntries))
        {
            if (long.TryParse(word, NumberStyles.None, CultureInfo.InvariantCulture, out long count))
            {
                counted += count;
            }
        }

        return n - counted;
    }
}
