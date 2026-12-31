public static class Solution
{
    /// <summary>
    /// Given a positive integer <paramref name="n"/>, you have to make a pile of n levels of stones.
    /// The first level has n stones.
    /// The number of stones in the next level is:
    /// <list type="bullet">
    /// <item><description>the next odd number if n is odd.</description></item>
    /// <item><description>the next even number if n is even.</description></item>
    /// </list>
    /// </summary>
    /// <param name="n">The number of levels, and the number of stones in the first level.</param>
    /// <returns>
    /// The number of stones in each level in a list, where the element at index i
    /// represents the number of stones in the level (i + 1).
    /// </returns>
    /// <example>
    /// <code>
    /// Solution.MakeAPile(3) // returns [3, 5, 7]
    /// </code>
    /// </example>
    public static List<long> MakeAPile(long n)
    {
        var levels = new List<long>();
        for (long i = 0; i < n; i++)
        {
            levels.Add(n + 2 * i);
        }
        return levels;
    }
}
