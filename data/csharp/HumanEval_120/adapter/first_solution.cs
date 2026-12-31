public static class Solution
{
    /// <summary>
    /// Given an array <paramref name="arr"/> of integers and a non-negative integer
    /// <paramref name="k"/>, returns an array of length <paramref name="k"/> with the
    /// <paramref name="k"/> largest numbers in <paramref name="arr"/>, sorted in ascending order.
    /// </summary>
    /// <remarks>
    /// <list type="number">
    /// <item><description>The length of the array is in the range [1, 1000].</description></item>
    /// <item><description>The elements of the array are in the range [-1000, 1000].</description></item>
    /// <item><description>0 &lt;= k &lt;= arr.Length</description></item>
    /// </list>
    /// </remarks>
    /// <example>
    /// <code>
    /// Maximum([-3, -4, 5], 3)                // returns [-4, -3, 5]
    /// Maximum([4, -4, 4], 2)                 // returns [4, 4]
    /// Maximum([-3, 2, 1, 2, -1, -2, 1], 1)   // returns [2]
    /// </code>
    /// </example>
    public static long[] Maximum(long[] arr, long k)
    {
        return arr.OrderDescending().Take((int)k).Order().ToArray();
    }
}
