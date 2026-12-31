public static class Solution
{
    /// <summary>
    /// Returns the median of the elements in the list <paramref name="numbers"/>.
    /// When the list has an even number of elements, the median is the average
    /// of the two middle elements in sorted order.
    /// </summary>
    /// <param name="numbers">A non-empty list of numbers, in any order.</param>
    /// <returns>The median of the elements.</returns>
    /// <example>
    /// <code>
    /// Median([3, 1, 2, 4, 5]) // returns 3.0
    /// Median([-10, 4, 6, 1000, 10, 20]) // returns 8.0
    /// </code>
    /// </example>
    public static double Median(List<double> numbers)
    {
        double[] sorted = numbers.ToArray();
        Array.Sort(sorted);

        int middle = sorted.Length / 2;
        return sorted.Length % 2 == 1
            ? sorted[middle]
            : (sorted[middle - 1] + sorted[middle]) / 2.0;
    }
}
