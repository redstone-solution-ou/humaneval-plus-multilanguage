public static class Solution
{
    /// <summary>
    /// Returns <c>true</c> if all numbers in the list <paramref name="numbers"/> are below
    /// the threshold <paramref name="threshold"/>; otherwise, <c>false</c>.
    /// </summary>
    /// <example>
    /// <code>
    /// Solution.BelowThreshold([1, 2, 4, 10], 100) // true
    /// Solution.BelowThreshold([1, 20, 4, 10], 5)  // false
    /// </code>
    /// </example>
    public static bool BelowThreshold(List<double> numbers, double threshold)
    {
        return numbers.All(number => number < threshold);
    }
}
