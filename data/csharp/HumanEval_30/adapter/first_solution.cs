public static class Solution
{
    /// <summary>
    /// Returns only the positive numbers in the list, in their original order.
    /// </summary>
    /// <param name="numbers">The numbers to filter.</param>
    /// <returns>A new list with the numbers that are greater than zero.</returns>
    /// <example>
    /// <code>
    /// GetPositive([-1, 2, -4, 5, 6])                      // returns [2, 5, 6]
    /// GetPositive([5, 3, -5, 2, -3, 3, 9, 0, 123, 1, -10]) // returns [5, 3, 2, 3, 9, 123, 1]
    /// </code>
    /// </example>
    public static List<double> GetPositive(List<double> numbers)
    {
        return numbers.Where(x => x > 0).ToList();
    }
}
