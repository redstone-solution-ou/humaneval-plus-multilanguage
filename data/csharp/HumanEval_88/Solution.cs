public static class Solution
{
    /// <summary>
    /// Given an array of non-negative integers, returns a sorted copy of the array.
    /// The copy is sorted in ascending order if the sum of the first and the last element
    /// of the given array is odd, and in descending order if that sum is even.
    /// </summary>
    /// <remarks>
    /// The given array must not be modified.
    /// </remarks>
    /// <param name="array">The array of non-negative integers; it may be empty.</param>
    /// <returns>A new array with the same elements in sorted order.</returns>
    /// <example>
    /// <code>
    /// SortArray([])                    // => []
    /// SortArray([5])                   // => [5]
    /// SortArray([2, 4, 3, 0, 1, 5])    // => [0, 1, 2, 3, 4, 5]
    /// SortArray([2, 4, 3, 0, 1, 5, 6]) // => [6, 5, 4, 3, 2, 1, 0]
    /// </code>
    /// </example>
    public static long[] SortArray(long[] array)
    {
        if (array.Length == 0)
        {
            return [];
        }

        long[] sorted = [.. array];
        Array.Sort(sorted);

        // The sum is even when both parities match; XOR avoids overflow of the sum.
        bool sumIsEven = ((array[0] ^ array[^1]) & 1) == 0;
        if (sumIsEven)
        {
            Array.Reverse(sorted);
        }

        return sorted;
    }
}
