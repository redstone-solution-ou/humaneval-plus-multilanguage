public static class Solution
{
    /// <summary>
    /// Given a non-empty array of integers <paramref name="arr"/> and an integer <paramref name="k"/>,
    /// returns the sum of the elements with at most two digits from the first
    /// <paramref name="k"/> elements of <paramref name="arr"/>.
    /// The minus sign of a negative number does not count as a digit.
    /// </summary>
    /// <remarks>
    /// Constraints:
    /// <list type="number">
    /// <item><description>1 &lt;= arr.Length &lt;= 100</description></item>
    /// <item><description>1 &lt;= k &lt;= arr.Length</description></item>
    /// </list>
    /// </remarks>
    /// <example>
    /// <code>
    /// Solution.AddElements([111, 21, 3, 4000, 5, 6, 7, 8, 9], 4) // returns 24, the sum of 21 + 3
    /// </code>
    /// </example>
    public static long AddElements(long[] arr, long k)
    {
        long sum = 0;
        for (int i = 0; i < arr.Length && i < k; i++)
        {
            if (arr[i] is >= -99 and <= 99)
            {
                sum += arr[i];
            }
        }
        return sum;
    }
}
