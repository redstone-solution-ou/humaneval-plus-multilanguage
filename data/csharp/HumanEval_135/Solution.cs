public static class Solution
{
    /// <summary>
    /// Returns the largest index of an element which is not greater than or equal to
    /// the element immediately preceding it. If no such element exists, returns -1.
    /// The given array will not contain duplicate values.
    /// </summary>
    /// <param name="arr">The array to search, without duplicate values.</param>
    /// <returns>The largest such zero-based index, or -1 if there is none.</returns>
    /// <example>
    /// <code>
    /// Solution.CanArrange([1, 2, 4, 3, 5]) // returns 3
    /// Solution.CanArrange([1, 2, 3])       // returns -1
    /// </code>
    /// </example>
    public static long CanArrange(double[] arr)
    {
        for (int i = arr.Length - 1; i > 0; i--)
        {
            if (arr[i] < arr[i - 1])
            {
                return i;
            }
        }

        return -1;
    }
}
