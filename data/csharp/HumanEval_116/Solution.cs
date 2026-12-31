using System.Numerics;

public static class Solution
{
    /// <summary>
    /// Sorts an array of integers in ascending order of the number of ones in their
    /// binary representation. Integers with the same number of ones are sorted by
    /// their decimal value, in ascending order.
    /// </summary>
    /// <remarks>
    /// For a negative integer, count the ones in the binary representation of its
    /// absolute value (for example, -6 has two ones, because 6 is 110 in binary).
    /// The decimal value used to break ties keeps its sign.
    /// </remarks>
    /// <param name="arr">The integers to sort. It may be empty.</param>
    /// <returns>A new array with the sorted integers.</returns>
    /// <example>
    /// <code>
    /// SortArray([1, 5, 2, 3, 4])      // returns [1, 2, 4, 3, 5]
    /// SortArray([-2, -3, -4, -5, -6]) // returns [-4, -2, -6, -5, -3]
    /// SortArray([1, 0, 2, 3, 4])      // returns [0, 1, 2, 4, 3]
    /// </code>
    /// </example>
    public static long[] SortArray(long[] arr)
    {
        return arr.OrderBy(CountOnes).ThenBy(x => x).ToArray();
    }

    private static int CountOnes(long value)
    {
        // Negating as ulong also handles long.MinValue.
        ulong magnitude = unchecked(value < 0 ? 0UL - (ulong)value : (ulong)value);
        return BitOperations.PopCount(magnitude);
    }
}
