public static class Solution
{
    /// <summary>
    /// Returns the sum of the magnitudes of the integers in <paramref name="arr"/>,
    /// multiplied by the product of the signs of all its numbers, where each sign
    /// is represented by 1, -1 or 0.
    /// </summary>
    /// <param name="arr">The array of integers.</param>
    /// <returns>
    /// The sum of magnitudes multiplied by the product of signs,
    /// or <c>null</c> if <paramref name="arr"/> is empty.
    /// </returns>
    /// <example>
    /// <code>
    /// Solution.ProdSigns([1, 2, 2, -4]) // -9
    /// Solution.ProdSigns([0, 1])        // 0
    /// Solution.ProdSigns([])            // null
    /// </code>
    /// </example>
    public static long? ProdSigns(long[] arr)
    {
        if (arr.Length == 0)
        {
            return null;
        }

        long sum = 0;
        long sign = 1;
        foreach (long value in arr)
        {
            sum += Math.Abs(value);
            sign *= Math.Sign(value);
        }

        return sum * sign;
    }
}
