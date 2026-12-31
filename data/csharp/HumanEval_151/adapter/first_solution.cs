public static class Solution
{
    /// <summary>
    /// Given a list of numbers, returns the sum of the squares of the numbers
    /// in the list that are odd. Numbers that are negative or not integers are ignored.
    /// </summary>
    /// <remarks>
    /// Each element is either a boxed <see cref="long"/> (an integer) or a boxed
    /// <see cref="double"/> (a floating-point number). A <see cref="double"/> never counts
    /// as an integer, even when it has no fractional part: <c>3.0</c> is ignored.
    /// </remarks>
    /// <param name="numbers">The numbers, each a <see cref="long"/> or a <see cref="double"/>.</param>
    /// <returns>The sum of the squares of the odd, non-negative integers, or 0 if the list is empty.</returns>
    /// <example>
    /// <code>
    /// Solution.DoubleTheDifference([1L, 3L, 2L, 0L]) // 1 + 9 + 0 + 0 = 10
    /// Solution.DoubleTheDifference([-1L, -2L, 0L])   // 0
    /// Solution.DoubleTheDifference([9L, -2L])        // 81
    /// Solution.DoubleTheDifference([0L])             // 0
    /// </code>
    /// </example>
    public static long DoubleTheDifference(List<object> numbers)
    {
        return numbers
            .OfType<long>()
            .Where(n => n > 0 && n % 2 != 0)
            .Sum(n => n * n);
    }
}
