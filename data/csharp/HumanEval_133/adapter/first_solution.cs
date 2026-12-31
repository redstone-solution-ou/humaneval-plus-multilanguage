public static class Solution
{
    /// <summary>
    /// Rounds each number in the given list up to the nearest integer (ceiling),
    /// and returns the sum of the squares of the rounded numbers.
    /// </summary>
    /// <param name="numbers">The numbers to round up and square.</param>
    /// <returns>The sum of the squared ceilings, or 0 for an empty list.</returns>
    /// <example>
    /// <code>
    /// SumSquares([1, 2, 3])      // 14
    /// SumSquares([1, 4, 9])      // 98
    /// SumSquares([1, 3, 5, 7])   // 84
    /// SumSquares([1.4, 4.2, 0])  // 29
    /// SumSquares([-2.4, 1, 1])   // 6
    /// </code>
    /// </example>
    public static long SumSquares(IReadOnlyList<double> numbers)
    {
        long sum = 0;
        foreach (double number in numbers)
        {
            long rounded = (long)Math.Ceiling(number);
            sum += rounded * rounded;
        }
        return sum;
    }
}
