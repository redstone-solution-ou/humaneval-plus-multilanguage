public static class Solution
{
    /// <summary>
    /// Returns the largest even integer in the inclusive range [<paramref name="x"/>, <paramref name="y"/>],
    /// or -1 if there is no such number.
    /// </summary>
    /// <param name="x">The lower bound of the range, a positive number.</param>
    /// <param name="y">The upper bound of the range, a positive number.</param>
    /// <returns>The largest even integer in the range, or -1 if the range contains none.</returns>
    /// <example>
    /// <code>
    /// Solution.ChooseNum(12, 15) // returns 14
    /// Solution.ChooseNum(13, 12) // returns -1
    /// </code>
    /// </example>
    public static long ChooseNum(long x, long y)
    {
        long candidate = y % 2 == 0 ? y : y - 1;
        return candidate >= x ? candidate : -1;
    }
}
